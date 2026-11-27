require('dotenv').config();
const express = require('express');
const { createServer } = require('http');
const { Server } = require('socket.io');
const cors = require('cors');

const app = express();
app.use(cors());

const httpServer = createServer(app);

const ALLOWED_ORIGINS = (process.env.ALLOWED_ORIGINS || 'http://localhost:5173,https://www.dermaapp.online,https://dermaapp.online').split(',');
const LARAVEL_API_URL = process.env.LARAVEL_API_URL || 'http://127.0.0.1:8000';
const PORT = process.env.PORT || 3001;

const io = new Server(httpServer, {
  cors: {
    origin: ALLOWED_ORIGINS,
    credentials: true
  }
});

// Track online users: userId -> { socketId, userName }
const onlineUsers = new Map();
// Track active calls: consultationId -> { callerId, calleeId, startedAt }
const activeCalls = new Map();
// Track call timeouts
const callTimeouts = new Map();

const RING_TIMEOUT_MS = 30000; // 30 seconds to answer

// Authenticate socket connections using Laravel Sanctum token
io.use(async (socket, next) => {
  const token = socket.handshake.auth.token;
  if (!token) {
    return next(new Error('Authentication token required'));
  }

  try {
    const response = await fetch(`${LARAVEL_API_URL}/api/auth/me`, {
      headers: { 'Authorization': `Bearer ${token}`, 'Accept': 'application/json' }
    });

    if (!response.ok) {
      return next(new Error('Invalid authentication token'));
    }

    const data = await response.json();
    const user = data.data?.user || data.data || data;
    socket.userId = user.id;
    socket.userName = user.name;
    socket.userType = user.user_type;
    next();
  } catch (err) {
    console.error('Auth error:', err.message);
    next(new Error('Authentication failed'));
  }
});

io.on('connection', (socket) => {
  console.log(`User connected: ${socket.userName} (ID: ${socket.userId})`);
  onlineUsers.set(String(socket.userId), { socketId: socket.id, userName: socket.userName });

  // Broadcast online status
  socket.broadcast.emit('user:online', { userId: socket.userId });

  // ─── CALL INITIATION ───
  socket.on('call:initiate', ({ targetUserId, consultationId }) => {
    const target = onlineUsers.get(String(targetUserId));

    if (!target) {
      socket.emit('call:unavailable', { targetUserId, reason: 'User is offline' });
      return;
    }

    // Check if either user is already in a call
    for (const [, call] of activeCalls) {
      if (call.callerId === socket.userId || call.calleeId === socket.userId ||
          call.callerId === targetUserId || call.calleeId === targetUserId) {
        socket.emit('call:busy', { targetUserId, reason: 'User is already in a call' });
        return;
      }
    }

    console.log(`Call initiated: ${socket.userName} -> User ${targetUserId} (Consultation: ${consultationId})`);

    io.to(target.socketId).emit('call:incoming', {
      callerId: socket.userId,
      callerName: socket.userName,
      consultationId
    });

    // Set ring timeout
    const timeout = setTimeout(() => {
      socket.emit('call:timeout', { targetUserId, consultationId });
      io.to(target.socketId).emit('call:missed', { callerId: socket.userId, consultationId });
      callTimeouts.delete(consultationId);
    }, RING_TIMEOUT_MS);

    callTimeouts.set(consultationId, timeout);
  });

  // ─── CALL ACCEPT ───
  socket.on('call:accept', ({ callerId, consultationId }) => {
    const caller = onlineUsers.get(String(callerId));

    // Clear ring timeout
    const timeout = callTimeouts.get(consultationId);
    if (timeout) {
      clearTimeout(timeout);
      callTimeouts.delete(consultationId);
    }

    if (caller) {
      activeCalls.set(consultationId, {
        callerId: Number(callerId),
        calleeId: socket.userId,
        startedAt: new Date()
      });

      io.to(caller.socketId).emit('call:accepted', {
        acceptedBy: socket.userId,
        consultationId
      });

      console.log(`Call accepted: Consultation ${consultationId}`);
    }
  });

  // ─── CALL REJECT ───
  socket.on('call:reject', ({ callerId, consultationId }) => {
    const caller = onlineUsers.get(String(callerId));

    const timeout = callTimeouts.get(consultationId);
    if (timeout) {
      clearTimeout(timeout);
      callTimeouts.delete(consultationId);
    }

    if (caller) {
      io.to(caller.socketId).emit('call:rejected', {
        rejectedBy: socket.userId,
        consultationId
      });
    }
  });

  // ─── WEBRTC SIGNALING ───
  socket.on('signal:offer', ({ targetUserId, offer }) => {
    const target = onlineUsers.get(String(targetUserId));
    if (target) {
      io.to(target.socketId).emit('signal:offer', {
        callerId: socket.userId,
        offer
      });
    }
  });

  socket.on('signal:answer', ({ targetUserId, answer }) => {
    const target = onlineUsers.get(String(targetUserId));
    if (target) {
      io.to(target.socketId).emit('signal:answer', {
        answererId: socket.userId,
        answer
      });
    }
  });

  socket.on('signal:ice-candidate', ({ targetUserId, candidate }) => {
    const target = onlineUsers.get(String(targetUserId));
    if (target) {
      io.to(target.socketId).emit('signal:ice-candidate', {
        userId: socket.userId,
        candidate
      });
    }
  });

  // ─── CALL END ───
  socket.on('call:end', ({ targetUserId, consultationId }) => {
    const target = onlineUsers.get(String(targetUserId));

    // Remove active call
    activeCalls.delete(consultationId);

    // Clear any pending timeout
    const timeout = callTimeouts.get(consultationId);
    if (timeout) {
      clearTimeout(timeout);
      callTimeouts.delete(consultationId);
    }

    if (target) {
      io.to(target.socketId).emit('call:ended', {
        endedBy: socket.userId,
        consultationId
      });
    }

    console.log(`Call ended: Consultation ${consultationId}`);
  });

  // ─── MEDIA CONTROLS ───
  socket.on('media:toggle', ({ targetUserId, type, enabled }) => {
    const target = onlineUsers.get(String(targetUserId));
    if (target) {
      io.to(target.socketId).emit('media:toggled', {
        userId: socket.userId,
        type, // 'audio' or 'video'
        enabled
      });
    }
  });

  // ─── CHECK USER ONLINE ───
  socket.on('user:check-online', ({ userId }, callback) => {
    const isOnline = onlineUsers.has(String(userId));
    if (typeof callback === 'function') {
      callback({ online: isOnline });
    }
  });

  // ─── DISCONNECT ───
  socket.on('disconnect', () => {
    console.log(`User disconnected: ${socket.userName} (ID: ${socket.userId})`);
    onlineUsers.delete(String(socket.userId));

    // End any active calls involving this user
    for (const [consultationId, call] of activeCalls) {
      if (call.callerId === socket.userId || call.calleeId === socket.userId) {
        const partnerId = call.callerId === socket.userId ? call.calleeId : call.callerId;
        const partner = onlineUsers.get(String(partnerId));
        if (partner) {
          io.to(partner.socketId).emit('call:ended', {
            endedBy: socket.userId,
            consultationId,
            reason: 'disconnected'
          });
        }
        activeCalls.delete(consultationId);
      }
    }

    socket.broadcast.emit('user:offline', { userId: socket.userId });
  });
});

// Health check endpoint
app.get('/health', (req, res) => {
  res.json({
    status: 'ok',
    connections: onlineUsers.size,
    activeCalls: activeCalls.size,
    uptime: process.uptime()
  });
});

httpServer.listen(PORT, () => {
  console.log(`DermaApp Signaling Server running on port ${PORT}`);
});

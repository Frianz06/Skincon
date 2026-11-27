import { ref, onUnmounted } from 'vue'
import { io } from 'socket.io-client'

const SIGNALING_URL = import.meta.env.VITE_SIGNALING_URL || 'http://localhost:3001'

const ICE_SERVERS = {
  iceServers: [
    { urls: ['stun:stun1.l.google.com:19302', 'stun:stun2.l.google.com:19302'] },
    {
      urls: ['turn:72.62.248.250:3478'],
      username: 'dermaapp',
      credential: 'DermaTurn2026!'
    },
  ],
  iceCandidatePoolSize: 10
}

// ─── MODULE-LEVEL SHARED STATE ───
// All state persists across page navigation within the SPA

// Socket singleton
let _socket = null
let _socketToken = null
let _socketRefCount = 0

// Call state (reactive — shared across all component instances)
const _callState = ref('idle')
const _incomingCall = ref(null)
const _callDuration = ref(0)
const _activeConsultationId = ref(null)
const _localStream = ref(null)
const _remoteStream = ref(null)
const _audioEnabled = ref(true)
const _videoEnabled = ref(true)
const _remoteAudioEnabled = ref(true)
const _remoteVideoEnabled = ref(true)
const _connectionQuality = ref('good')
const _error = ref(null)

// WebRTC (non-reactive — module-level)
let _peerConnection = null
let _pendingCandidates = []
let _currentTargetUserId = null
let _currentConsultationId = null
let _durationInterval = null
let _statsInterval = null

// ─── SOCKET MANAGEMENT ───
function getSharedSocket(token) {
  if (_socket?.connected && _socketToken === token) {
    _socketRefCount++
    return _socket
  }

  if (_socket) {
    _socket.disconnect()
    _socket = null
  }

  _socketToken = token
  _socketRefCount = 1

  _socket = io(SIGNALING_URL, {
    auth: { token },
    transports: ['websocket', 'polling'],
    reconnection: true,
    reconnectionAttempts: 10,
    reconnectionDelay: 1000
  })

  _socket.on('connect', () => {
    console.log('Signaling server connected')
  })

  _socket.on('connect_error', (err) => {
    console.error('Signaling connection error:', err.message)
  })

  return _socket
}

function releaseSharedSocket() {
  _socketRefCount--
  if (_socketRefCount <= 0 && _socket) {
    _socket.disconnect()
    _socket = null
    _socketToken = null
    _socketRefCount = 0
  }
}

// ─── SHARED FUNCTIONS (operate on module-level state) ───

function _getLocalStream(videoConstraints = true) {
  return navigator.mediaDevices.getUserMedia({
    video: videoConstraints ? {
      width: { ideal: 1280, max: 1920 },
      height: { ideal: 720, max: 1080 },
      facingMode: 'user'
    } : false,
    audio: {
      echoCancellation: true,
      noiseSuppression: true,
      autoGainControl: true
    }
  })
}

function _createPeerConnection() {
  _peerConnection = new RTCPeerConnection(ICE_SERVERS)

  if (_localStream.value) {
    _localStream.value.getTracks().forEach(track => {
      _peerConnection.addTrack(track, _localStream.value)
    })
  }

  _peerConnection.ontrack = (event) => {
    _remoteStream.value = event.streams[0]
  }

  _peerConnection.onicecandidate = (event) => {
    if (event.candidate && _socket) {
      _socket.emit('signal:ice-candidate', {
        targetUserId: _currentTargetUserId,
        candidate: event.candidate
      })
    }
  }

  _peerConnection.onconnectionstatechange = () => {
    const state = _peerConnection?.connectionState
    console.log('Connection state:', state)
    switch (state) {
      case 'connected':
        _callState.value = 'connected'
        _startDurationTimer()
        _startQualityMonitor()
        break
      case 'disconnected':
        _connectionQuality.value = 'poor'
        break
      case 'failed':
        _error.value = 'Connection failed. Please try again.'
        _hangup()
        break
      case 'closed':
        _callState.value = 'ended'
        break
    }
  }

  _peerConnection.oniceconnectionstatechange = () => {
    if (_peerConnection?.iceConnectionState === 'failed') {
      _peerConnection.restartIce()
    }
  }

  _pendingCandidates.forEach(candidate => {
    // A call expression, not a bare `console.error` reference: esbuild's
    // production `drop` only strips calls, so a reference would survive.
    _peerConnection.addIceCandidate(new RTCIceCandidate(candidate))
      .catch((err) => console.error('Failed to add ICE candidate:', err))
  })
  _pendingCandidates = []

  return _peerConnection
}

async function _createOffer() {
  _createPeerConnection()
  const offer = await _peerConnection.createOffer({
    offerToReceiveAudio: true,
    offerToReceiveVideo: true
  })
  await _peerConnection.setLocalDescription(offer)
  _socket.emit('signal:offer', {
    targetUserId: _currentTargetUserId,
    offer: _peerConnection.localDescription
  })
}

async function _handleOffer(callerId, offer) {
  _currentTargetUserId = callerId
  _createPeerConnection()
  await _peerConnection.setRemoteDescription(new RTCSessionDescription(offer))
  const answer = await _peerConnection.createAnswer()
  await _peerConnection.setLocalDescription(answer)
  _socket.emit('signal:answer', {
    targetUserId: callerId,
    answer: _peerConnection.localDescription
  })
}

async function _handleAnswer(answer) {
  if (_peerConnection) {
    await _peerConnection.setRemoteDescription(new RTCSessionDescription(answer))
  }
}

async function _handleIceCandidate(candidate) {
  if (_peerConnection && _peerConnection.remoteDescription) {
    await _peerConnection.addIceCandidate(new RTCIceCandidate(candidate))
  } else {
    _pendingCandidates.push(candidate)
  }
}

function _startDurationTimer() {
  _callDuration.value = 0
  if (_durationInterval) clearInterval(_durationInterval)
  _durationInterval = setInterval(() => {
    _callDuration.value++
  }, 1000)
}

function _startQualityMonitor() {
  if (_statsInterval) clearInterval(_statsInterval)
  _statsInterval = setInterval(async () => {
    if (!_peerConnection) return
    try {
      const stats = await _peerConnection.getStats()
      stats.forEach(report => {
        if (report.type === 'inbound-rtp' && report.kind === 'video') {
          const packetsLost = report.packetsLost || 0
          const packetsReceived = report.packetsReceived || 0
          const total = packetsLost + packetsReceived
          if (total > 0) {
            const lossRate = packetsLost / total
            if (lossRate > 0.1) _connectionQuality.value = 'poor'
            else if (lossRate > 0.03) _connectionQuality.value = 'fair'
            else _connectionQuality.value = 'good'
          }
        }
      })
    } catch {
      // Stats not available
    }
  }, 5000)
}

function _cleanup() {
  if (_durationInterval) { clearInterval(_durationInterval); _durationInterval = null }
  if (_statsInterval) { clearInterval(_statsInterval); _statsInterval = null }
  _peerConnection?.close()
  _peerConnection = null
  _localStream.value?.getTracks().forEach(t => t.stop())
  _localStream.value = null
  _remoteStream.value = null
  _pendingCandidates = []
  _currentTargetUserId = null
  _currentConsultationId = null
  _activeConsultationId.value = null
  _audioEnabled.value = true
  _videoEnabled.value = true
  _remoteAudioEnabled.value = true
  _remoteVideoEnabled.value = true
  _connectionQuality.value = 'good'
  _callDuration.value = 0
}

function _hangup() {
  if (_socket && _currentTargetUserId) {
    _socket.emit('call:end', {
      targetUserId: _currentTargetUserId,
      consultationId: _currentConsultationId
    })
  }
  _callState.value = 'ended'
  _cleanup()
}

// ─── COMPOSABLE (per-component interface to shared state) ───

export function useVideoCall() {
  function connectSocket(token) {
    const sock = getSharedSocket(token)

    // Rebind event listeners (last component to call connectSocket owns the handlers)
    sock.off('call:incoming')
    sock.off('call:accepted')
    sock.off('call:rejected')
    sock.off('call:unavailable')
    sock.off('call:busy')
    sock.off('call:timeout')
    sock.off('call:missed')
    sock.off('call:ended')
    sock.off('signal:offer')
    sock.off('signal:answer')
    sock.off('signal:ice-candidate')
    sock.off('media:toggled')

    sock.on('call:incoming', (data) => {
      _incomingCall.value = data
      _callState.value = 'incoming'
    })

    sock.on('call:accepted', async () => {
      _callState.value = 'connecting'
      await _createOffer()
    })

    sock.on('call:rejected', () => {
      _callState.value = 'ended'
      _cleanup()
    })

    sock.on('call:unavailable', ({ reason }) => {
      _error.value = reason || 'User is not available'
      _callState.value = 'idle'
    })

    sock.on('call:busy', ({ reason }) => {
      _error.value = reason || 'User is busy'
      _callState.value = 'idle'
    })

    sock.on('call:timeout', () => {
      _error.value = 'No answer'
      _callState.value = 'ended'
      _cleanup()
    })

    sock.on('call:missed', () => {
      _incomingCall.value = null
      _callState.value = 'idle'
    })

    sock.on('call:ended', () => {
      _callState.value = 'ended'
      _cleanup()
    })

    sock.on('signal:offer', async ({ callerId, offer }) => {
      await _handleOffer(callerId, offer)
    })

    sock.on('signal:answer', async ({ answer }) => {
      await _handleAnswer(answer)
    })

    sock.on('signal:ice-candidate', async ({ candidate }) => {
      await _handleIceCandidate(candidate)
    })

    sock.on('media:toggled', ({ type, enabled }) => {
      if (type === 'audio') _remoteAudioEnabled.value = enabled
      if (type === 'video') _remoteVideoEnabled.value = enabled
    })

    _error.value = null
    return sock
  }

  async function getLocalStream(videoConstraints = true) {
    try {
      const stream = await _getLocalStream(videoConstraints)
      _localStream.value = stream
      return stream
    } catch (err) {
      console.error('Failed to get media:', err)
      if (err.name === 'NotAllowedError') {
        _error.value = 'Camera/microphone permission denied. Please allow access in your browser settings.'
      } else if (err.name === 'NotFoundError') {
        _error.value = 'No camera or microphone found on this device.'
      } else {
        _error.value = 'Failed to access camera/microphone.'
      }
      throw err
    }
  }

  async function initiateCall(targetUserId, consultationId) {
    _currentTargetUserId = targetUserId
    _currentConsultationId = consultationId
    _activeConsultationId.value = consultationId
    _callState.value = 'ringing'
    _error.value = null

    await getLocalStream()
    _socket.emit('call:initiate', { targetUserId, consultationId })
  }

  async function acceptCall() {
    if (!_incomingCall.value) return

    _currentTargetUserId = _incomingCall.value.callerId
    _currentConsultationId = _incomingCall.value.consultationId
    _activeConsultationId.value = _incomingCall.value.consultationId
    _error.value = null

    await getLocalStream()
    _socket.emit('call:accept', {
      callerId: _incomingCall.value.callerId,
      consultationId: _incomingCall.value.consultationId
    })

    _callState.value = 'connecting'
    _incomingCall.value = null
  }

  async function acceptCallDirect(callerId, consultationId) {
    _currentTargetUserId = callerId
    _currentConsultationId = consultationId
    _activeConsultationId.value = consultationId
    _error.value = null

    await getLocalStream()
    _socket.emit('call:accept', {
      callerId: Number(callerId),
      consultationId: Number(consultationId)
    })

    _callState.value = 'connecting'
    _incomingCall.value = null
  }

  function rejectCall() {
    if (!_incomingCall.value) return

    _socket.emit('call:reject', {
      callerId: _incomingCall.value.callerId,
      consultationId: _incomingCall.value.consultationId
    })

    _incomingCall.value = null
    _callState.value = 'idle'
  }

  function toggleAudio() {
    if (_localStream.value) {
      const tracks = _localStream.value.getAudioTracks()
      tracks.forEach(t => { t.enabled = !t.enabled })
      _audioEnabled.value = tracks[0]?.enabled ?? false
      _socket?.emit('media:toggle', {
        targetUserId: _currentTargetUserId,
        type: 'audio',
        enabled: _audioEnabled.value
      })
    }
  }

  function toggleVideo() {
    if (_localStream.value) {
      const tracks = _localStream.value.getVideoTracks()
      tracks.forEach(t => { t.enabled = !t.enabled })
      _videoEnabled.value = tracks[0]?.enabled ?? false
      _socket?.emit('media:toggle', {
        targetUserId: _currentTargetUserId,
        type: 'video',
        enabled: _videoEnabled.value
      })
    }
  }

  async function switchCamera() {
    if (!_localStream.value || !_peerConnection) return
    const currentTrack = _localStream.value.getVideoTracks()[0]
    const currentFacing = currentTrack?.getSettings().facingMode || 'user'
    const newFacing = currentFacing === 'user' ? 'environment' : 'user'

    try {
      const newStream = await navigator.mediaDevices.getUserMedia({
        video: { facingMode: newFacing }
      })
      const newTrack = newStream.getVideoTracks()[0]
      const sender = _peerConnection.getSenders().find(s => s.track?.kind === 'video')
      if (sender) {
        await sender.replaceTrack(newTrack)
      }
      currentTrack.stop()
      _localStream.value.removeTrack(currentTrack)
      _localStream.value.addTrack(newTrack)
    } catch (err) {
      console.error('Failed to switch camera:', err)
    }
  }

  async function shareScreen() {
    if (!_peerConnection) return
    try {
      const screenStream = await navigator.mediaDevices.getDisplayMedia({ video: true })
      const screenTrack = screenStream.getVideoTracks()[0]
      const sender = _peerConnection.getSenders().find(s => s.track?.kind === 'video')
      const originalTrack = _localStream.value?.getVideoTracks()[0]

      if (sender) {
        await sender.replaceTrack(screenTrack)
      }

      screenTrack.onended = () => {
        if (sender && originalTrack) {
          sender.replaceTrack(originalTrack)
        }
      }
    } catch (err) {
      if (err.name !== 'AbortError') {
        console.error('Screen share failed:', err)
      }
    }
  }

  function disconnectSocket() {
    _cleanup()
    releaseSharedSocket()
  }

  function formatDuration(seconds) {
    const m = Math.floor(seconds / 60).toString().padStart(2, '0')
    const s = (seconds % 60).toString().padStart(2, '0')
    return `${m}:${s}`
  }

  onUnmounted(() => {
    releaseSharedSocket()
  })

  return {
    // State (all shared refs)
    localStream: _localStream,
    remoteStream: _remoteStream,
    callState: _callState,
    audioEnabled: _audioEnabled,
    videoEnabled: _videoEnabled,
    remoteAudioEnabled: _remoteAudioEnabled,
    remoteVideoEnabled: _remoteVideoEnabled,
    callDuration: _callDuration,
    connectionQuality: _connectionQuality,
    incomingCall: _incomingCall,
    error: _error,
    // Connection
    connectSocket, disconnectSocket,
    // Call actions
    initiateCall, acceptCall, acceptCallDirect, rejectCall, hangup: _hangup,
    // Media controls
    toggleAudio, toggleVideo, switchCamera, shareScreen,
    // Utils
    formatDuration
  }
}

// Lightweight read-only access to call state (for floating indicator, etc.)
export function useActiveCall() {
  function formatDuration(seconds) {
    const m = Math.floor(seconds / 60).toString().padStart(2, '0')
    const s = (seconds % 60).toString().padStart(2, '0')
    return `${m}:${s}`
  }

  return {
    callState: _callState,
    callDuration: _callDuration,
    activeConsultationId: _activeConsultationId,
    incomingCall: _incomingCall,
    formatDuration
  }
}

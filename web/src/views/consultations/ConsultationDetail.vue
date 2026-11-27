<template>
  <div class="h-[calc(100vh-4rem)] lg:h-[calc(100vh-2rem)] flex flex-col">
    <!-- Loading State -->
    <div v-if="loading" class="flex-1 flex items-center justify-center bg-white rounded-xl">
      <div class="text-center">
        <svg class="animate-spin h-12 w-12 text-purple-600 mx-auto" fill="none" viewBox="0 0 24 24">
          <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
          <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
        </svg>
        <p class="mt-4 text-sm text-gray-600">Loading consultation...</p>
      </div>
    </div>

    <!-- Messenger Layout -->
    <div v-else-if="consultation" class="flex-1 flex bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
      
      <!-- Main Chat Area (Left) -->
      <div class="flex-1 flex flex-col min-w-0">
        <!-- Chat Header -->
        <div class="shrink-0 border-b border-gray-200 px-3 py-2 lg:px-6 lg:py-4 bg-white">
          <div class="flex items-center justify-between gap-2">
            <div class="flex items-center gap-2 lg:gap-4 min-w-0">
              <button @click="$router.back()" class="p-1.5 lg:p-2 text-gray-400 hover:text-gray-600 hover:bg-gray-100 rounded-lg transition flex-shrink-0">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
                </svg>
              </button>
              <div class="flex items-center gap-2 lg:gap-3 min-w-0">
                <div class="h-9 w-9 lg:h-12 lg:w-12 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center flex-shrink-0">
                  <span class="text-white text-sm lg:text-lg font-bold">{{ getInitials(consultation.patient?.name || 'P') }}</span>
                </div>
                <div class="min-w-0">
                  <h1 class="text-sm lg:text-lg font-semibold text-gray-900 truncate">{{ consultation.patient?.name || 'Walk-in Patient' }}</h1>
                  <div class="flex items-center gap-1 lg:gap-2">
                    <span :class="getStatusBadgeClass(consultation.status)" class="inline-flex items-center px-1.5 lg:px-2 py-0.5 rounded-full text-xs font-medium">
                      <span :class="getStatusDotClass(consultation.status)" class="w-1.5 h-1.5 rounded-full mr-1"></span>
                      {{ formatStatus(consultation.status) }}
                    </span>
                    <span v-if="consultation.type" :class="getTypeBadgeClass(consultation.type)" class="inline-flex items-center px-1.5 lg:px-2 py-0.5 rounded-full text-xs font-medium">
                      {{ formatConsultationType(consultation.type) }}
                    </span>
                    <span class="text-xs text-gray-500 hidden sm:inline">{{ consultation.consultation_number }}</span>
                  </div>
                </div>
              </div>
            </div>
            <div class="flex items-center gap-2">
              <button @click="showInfoPanel = !showInfoPanel" :class="showInfoPanel ? 'bg-purple-100 text-purple-600' : 'text-gray-400 hover:text-gray-600 hover:bg-gray-100'" class="p-2 rounded-lg transition lg:hidden">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
              </button>
              <router-link
                v-if="isChatOpen && consultation.type !== 'in_person'"
                :to="`/consultations/${consultation.id}/video-call?autoStart=true`"
                class="p-2 text-blue-500 hover:text-blue-700 hover:bg-blue-50 rounded-lg transition"
                title="Start Video Call"
              >
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
                </svg>
              </router-link>
              <button v-if="isChatOpen" @click="refreshMessages" :disabled="loadingMessages" class="p-2 text-gray-400 hover:text-gray-600 hover:bg-gray-100 rounded-lg transition">
                <svg :class="{'animate-spin': loadingMessages}" class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
                </svg>
              </button>
            </div>
          </div>
        </div>

        <!-- In-Person Visit Banner -->
        <div v-if="consultation.type === 'in_person'" class="shrink-0 bg-green-50 border-b border-green-200 px-3 lg:px-6 py-2">
          <div class="flex items-center gap-2 text-sm text-green-800">
            <svg class="h-4 w-4 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
            </svg>
            <span class="font-medium">In-Person Visit</span>
            <span v-if="consultation.clinic?.name" class="text-green-600">&mdash; {{ consultation.clinic.name }}<span v-if="consultation.clinic?.address">, {{ consultation.clinic.address }}</span></span>
          </div>
        </div>

        <!-- Messages Container -->
        <div ref="messagesContainer" class="flex-1 overflow-y-auto p-3 lg:p-6 space-y-3 lg:space-y-4 bg-gray-50">
          <div v-if="loadingMessages && messages.length === 0" class="flex items-center justify-center h-full">
            <svg class="animate-spin h-8 w-8 text-purple-600" fill="none" viewBox="0 0 24 24">
              <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
              <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
            </svg>
          </div>

          <div v-else-if="messages.length === 0 && isChatVisible" class="flex flex-col items-center justify-center h-full text-gray-500">
            <div class="w-20 h-20 rounded-full bg-purple-100 flex items-center justify-center mb-4">
              <svg class="h-10 w-10 text-purple-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z" />
              </svg>
            </div>
            <p class="text-lg font-medium text-gray-700">No messages yet</p>
            <p class="text-sm text-gray-400 mt-1">{{ consultation.status === 'pending' ? 'Accept the booking to start the conversation' : 'Start the conversation with your patient' }}</p>
          </div>

          <!-- Chat not available message -->
          <div v-else-if="!isChatVisible" class="flex flex-col items-center justify-center h-full text-gray-500">
            <div class="w-20 h-20 rounded-full bg-gray-100 flex items-center justify-center mb-4">
              <svg class="h-10 w-10 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
              </svg>
            </div>
            <p class="text-lg font-medium text-gray-700">Chat not available</p>
            <p class="text-sm text-gray-400 mt-1">Accept and start the consultation to begin chatting</p>
          </div>

          <template v-else>
            <!-- Date separator -->
            <div v-for="(group, date) in groupedMessages" :key="date">
              <div class="flex items-center my-6">
                <div class="flex-1 border-t border-gray-200"></div>
                <span class="px-4 py-1 text-xs font-medium text-gray-500 bg-gray-100 rounded-full">{{ formatMessageDate(date) }}</span>
                <div class="flex-1 border-t border-gray-200"></div>
              </div>

              <!-- Messages -->
              <template v-for="message in group" :key="message.id">
                <!-- System message (centered) -->
                <div v-if="message.message_type === 'system'" class="flex justify-center mb-4">
                  <div class="bg-gray-100 border border-gray-200 rounded-2xl px-4 py-2.5 max-w-lg">
                    <p class="text-xs text-gray-500 text-center whitespace-pre-line leading-relaxed">{{ message.message }}</p>
                    <p class="text-[10px] text-gray-400 text-center mt-1">{{ formatMessageTime(message.created_at) }}</p>
                  </div>
                </div>

                <!-- Regular message (left/right) -->
                <div v-else :class="[
                  'flex mb-4',
                  isOwnMessage(message) ? 'justify-end' : 'justify-start'
                ]">
                <!-- Avatar for received messages -->
                <div v-if="!isOwnMessage(message)" class="shrink-0 mr-3">
                  <div class="h-8 w-8 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center">
                    <span class="text-white text-xs font-bold">{{ getInitials(consultation.patient?.name || 'P') }}</span>
                  </div>
                </div>

                <div :class="[
                  'max-w-md rounded-2xl px-4 py-3 shadow-sm',
                  isOwnMessage(message)
                    ? 'bg-purple-600 text-white rounded-br-md'
                    : 'bg-white text-gray-900 rounded-bl-md border border-gray-100'
                ]">
                  <p v-if="message.is_auto_reply" class="inline-flex items-center gap-1 text-[10px] font-semibold uppercase tracking-wide text-amber-700 bg-amber-50 border border-amber-200 rounded-full px-2 py-0.5 mb-1">Automated reply</p>

                  <!-- Text message -->
                  <p v-if="message.message_type === 'text'" class="text-sm whitespace-pre-wrap break-words leading-relaxed">
                    {{ message.message }}
                  </p>
                  
                  <!-- Image message -->
                  <div v-else-if="message.message_type === 'image'" class="space-y-2">
                    <img 
                      :src="`${storageBaseURL}/${message.image_path}`" 
                      alt="Image" 
                      class="rounded-xl max-w-full cursor-pointer hover:opacity-90 transition"
                      @click="openChatImageModal(message)"
                    />
                    <p v-if="message.message" class="text-sm whitespace-pre-wrap break-words leading-relaxed">
                      {{ message.message }}
                    </p>
                  </div>

                  <!-- Recommendation message -->
                  <div v-else-if="message.message_type === 'recommendation'" class="space-y-2">
                    <div class="bg-white/10 rounded-xl p-3 border border-white/20">
                      <div class="flex items-center gap-2 mb-2">
                        <svg class="w-4 h-4 text-amber-400" fill="currentColor" viewBox="0 0 20 20">
                          <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
                        </svg>
                        <span class="text-xs font-medium opacity-90">Recommendation</span>
                      </div>
                      <div v-if="message.product" class="flex items-center gap-3">
                        <img 
                          v-if="message.product.image_url" 
                          :src="message.product.image_url" 
                          :alt="message.product.name"
                          class="w-12 h-12 rounded-lg object-cover bg-white"
                        />
                        <div class="flex-1 min-w-0">
                          <p class="font-medium text-sm truncate">{{ message.product.name }}</p>
                          <p class="text-xs opacity-75">₱{{ parseFloat(message.product.price).toFixed(2) }}</p>
                        </div>
                      </div>
                      <div v-else-if="message.service" class="flex items-center gap-3">
                        <div class="w-12 h-12 rounded-lg bg-white/20 flex items-center justify-center">
                          <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z" />
                          </svg>
                        </div>
                        <div class="flex-1 min-w-0">
                          <p class="font-medium text-sm truncate">{{ message.service.name }}</p>
                          <p class="text-xs opacity-75">₱{{ parseFloat(message.service.price).toFixed(2) }}</p>
                        </div>
                      </div>
                    </div>
                    <p v-if="message.message" class="text-sm whitespace-pre-wrap break-words leading-relaxed">
                      {{ message.message }}
                    </p>
                  </div>

                  <!-- Timestamp -->
                  <p :class="[
                    'text-xs mt-1.5',
                    isOwnMessage(message) ? 'text-purple-200' : 'text-gray-400'
                  ]">
                    {{ formatMessageTime(message.created_at) }}
                    <span v-if="isOwnMessage(message) && message.is_read" class="ml-1">✓✓</span>
                  </p>
                </div>
              </div>
              </template>
            </div>
          </template>
        </div>

        <!-- Message Input -->
        <div v-if="isChatOpen" class="shrink-0 border-t border-gray-200 p-2 lg:p-4 bg-white">
          <form @submit.prevent="sendMessage" class="flex items-end gap-1.5 lg:gap-3">
            <label class="cursor-pointer p-2.5 text-gray-400 hover:text-purple-600 hover:bg-purple-50 rounded-xl transition">
              <input type="file" accept="image/*" class="hidden" @change="handleImageSelect" :disabled="sendingMessage" />
              <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
              </svg>
            </label>
            <!-- Recommend Product/Service Button -->
            <button
              type="button"
              @click="openRecommendModal"
              class="hidden sm:block p-2.5 text-gray-400 hover:text-amber-600 hover:bg-amber-50 rounded-xl transition"
              title="Recommend a product or service"
            >
              <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0 00.95.69h4.915c.969 0 1.371 1.24.588 1.81l-3.976 2.888a1 1 0 00-.363 1.118l1.518 4.674c.3.922-.755 1.688-1.538 1.118l-3.976-2.888a1 1 0 00-1.176 0l-3.976 2.888c-.783.57-1.838-.197-1.538-1.118l1.518-4.674a1 1 0 00-.363-1.118l-3.976-2.888c-.784-.57-.38-1.81.588-1.81h4.914a1 1 0 00.951-.69l1.519-4.674z" />
              </svg>
            </button>
            <div class="flex-1">
              <textarea 
                v-model="newMessage" 
                rows="1"
                class="w-full px-4 py-3 border border-gray-200 rounded-2xl focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent resize-none text-sm bg-gray-50"
                placeholder="Type your message..."
                @keydown.enter.exact.prevent="sendMessage"
                :disabled="sendingMessage"
              ></textarea>
            </div>
            <button 
              type="submit" 
              :disabled="!newMessage.trim() || sendingMessage"
              class="p-3 bg-purple-600 text-white rounded-xl hover:bg-purple-700 disabled:opacity-50 disabled:cursor-not-allowed transition flex items-center justify-center"
            >
              <span v-if="sendingMessage" class="animate-spin h-5 w-5 border-2 border-white border-t-transparent rounded-full"></span>
              <svg v-else class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 19l9 2-9-18-9 18 9-2zm0 0v-8" />
              </svg>
            </button>
          </form>
        </div>

        <!-- Chat closed message -->
        <div v-else-if="consultation.status === 'completed'" class="shrink-0 border-t border-gray-200 p-4 bg-gray-50 text-center">
          <p class="text-sm text-gray-500">This consultation has been closed. You can reopen it from the sidebar if needed.</p>
        </div>

        <!-- Action Bar for non-chat status -->
        <div v-else class="shrink-0 border-t border-gray-200 p-4 bg-white">
          <!-- Awaiting Payment Info (for assigned but not paid) -->
          <div v-if="consultation.status === 'assigned' && !consultation.is_paid" class="mb-4 p-4 bg-amber-50 border border-amber-200 rounded-xl">
            <div class="flex items-center gap-3">
              <div class="shrink-0">
                <svg class="h-6 w-6 text-amber-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
              </div>
              <div>
                <p class="text-sm font-medium text-amber-800">Awaiting Patient Payment</p>
                <p class="text-xs text-amber-600">You've accepted this consultation. Chat will open once the patient completes payment.</p>
              </div>
            </div>
          </div>

          <!-- Scheduled Waiting Banner -->
          <div v-if="isScheduledWaiting" class="mb-4 p-4 bg-blue-50 border border-blue-200 rounded-xl">
            <div class="flex items-center justify-between gap-3">
              <div class="flex items-center gap-3">
                <div class="shrink-0">
                  <svg class="h-6 w-6 text-blue-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
                  </svg>
                </div>
                <div>
                  <p class="text-sm font-medium text-blue-800">Consultation Scheduled</p>
                  <p class="text-xs text-blue-600">Chat will open on {{ formatScheduledDate(consultation.scheduled_at) }}</p>
                  <p class="text-xs text-blue-500 mt-1">{{ countdownText }}</p>
                </div>
              </div>
              <button
                @click="openRescheduleModal"
                class="px-4 py-2 text-sm font-medium text-blue-700 bg-blue-100 hover:bg-blue-200 rounded-lg transition-colors shrink-0"
              >
                Reschedule
              </button>
            </div>
          </div>
          
          <div class="flex items-center justify-center gap-3">
            <!-- Accept Button (available for all pending consultations) -->
            <button 
              v-if="consultation.status === 'pending' && canAcceptConsultation" 
              @click="acceptConsultation" 
              :disabled="accepting" 
              class="px-6 py-2.5 bg-green-600 hover:bg-green-700 text-white font-medium rounded-xl transition-colors disabled:opacity-50"
            >
              {{ accepting ? 'Accepting...' : 'Accept Booking' }}
            </button>
            
            <!-- Cancel/Reject Button (can cancel before payment is made) -->
            <button 
              v-if="consultation.status === 'pending' && canAcceptConsultation" 
              @click="showRejectModal = true" 
              class="px-6 py-2.5 border border-red-200 text-red-600 hover:bg-red-50 font-medium rounded-xl transition-colors"
            >
              Decline
            </button>
            
            <!-- Cancel for assigned (unpaid) -->
            <button 
              v-if="consultation.status === 'assigned' && !consultation.is_paid" 
              @click="showCancelModal = true" 
              class="px-6 py-2.5 border border-red-200 text-red-600 hover:bg-red-50 font-medium rounded-xl transition-colors"
            >
              Cancel Booking
            </button>
          </div>
        </div>
      </div>

      <!-- Right Sidebar - Info Panel -->
      <div :class="[
        'border-l border-gray-200 bg-white overflow-y-auto transition-all duration-300',
        showInfoPanel ? 'fixed inset-0 z-40 w-full lg:static lg:z-auto lg:w-80' : 'hidden lg:block lg:w-80'
      ]">
        <!-- Close button for mobile -->
        <div class="lg:hidden flex items-center justify-between px-4 py-3 border-b border-gray-200">
          <h3 class="font-semibold text-gray-900">Consultation Info</h3>
          <button @click="showInfoPanel = false" class="p-2 text-gray-400 hover:text-gray-600 hover:bg-gray-100 rounded-lg">
            <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
        </div>

        <!-- Patient Profile -->
        <div class="p-6 border-b border-gray-100">
          <div class="text-center">
            <div class="h-20 w-20 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center mx-auto mb-3">
              <span class="text-white text-2xl font-bold">{{ getInitials(consultation.patient?.name || 'P') }}</span>
            </div>
            <h3 class="text-lg font-semibold text-gray-900">{{ consultation.patient?.name || 'Walk-in Patient' }}</h3>
            <p class="text-sm text-gray-500">{{ consultation.patient?.email || 'No account linked' }}</p>
          </div>
        </div>

        <!-- Pay Later Banner -->
        <div v-if="isPayLaterPending" class="p-4 border-b border-gray-100">
          <div class="bg-amber-50 border border-amber-200 rounded-xl p-4 mb-3">
            <div class="flex items-center gap-2 mb-2">
              <svg class="h-5 w-5 text-amber-600 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
              <p class="text-sm font-semibold text-amber-800">Pay Later - Payment Pending</p>
            </div>
            <p class="text-xs text-amber-700 mb-3">Patient selected pay later. Collect ₱{{ parseFloat(consultation.consultation_fee).toFixed(2) }} during or after the consultation.</p>
            <button
              @click="showCollectPaymentConfirm = true"
              :disabled="collectingPayment"
              class="w-full px-3 py-2 bg-amber-600 hover:bg-amber-700 text-white text-sm font-medium rounded-lg transition-colors disabled:opacity-50 flex items-center justify-center gap-2"
            >
              <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
              </svg>
              {{ collectingPayment ? 'Processing...' : 'Mark as Paid' }}
            </button>
          </div>
        </div>

        <!-- Quick Actions -->
        <div v-if="consultation.status === 'in_progress'" class="p-4 border-b border-gray-100 space-y-2">
          <button @click="completeConsultation" :disabled="completing" class="w-full px-4 py-2.5 bg-green-600 hover:bg-green-700 text-white font-medium rounded-xl transition-colors flex items-center justify-center gap-2 disabled:opacity-50">
            <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
            </svg>
            {{ completing ? 'Closing...' : 'End Consultation' }}
          </button>
          <!-- Info about scheduled date restriction -->
          <p v-if="consultation.scheduled_at && isScheduledDateFuture" class="text-xs text-gray-500 text-center">
            Can close after {{ formatScheduledDate(consultation.scheduled_at) }}
          </p>
        </div>

        <!-- Reopen for completed consultations -->
        <div v-if="consultation.status === 'completed' && consultation.is_paid" class="p-4 border-b border-gray-100">
          <button @click="reopenConsultation" :disabled="reopening" class="w-full px-4 py-2.5 bg-purple-600 hover:bg-purple-700 text-white font-medium rounded-xl transition-colors flex items-center justify-center gap-2 disabled:opacity-50">
            <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
            </svg>
            {{ reopening ? 'Reopening...' : 'Reopen Consultation' }}
          </button>
          <p class="text-xs text-gray-500 text-center mt-2">Forgot something? Reopen the chat.</p>
        </div>

        <!-- Consultation Details -->
        <div class="p-4 space-y-4">
          <!-- Status & Type -->
          <div class="bg-gray-50 rounded-xl p-4">
            <h4 class="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-3">Consultation Info</h4>
            <div class="space-y-3">
              <div class="flex justify-between items-center">
                <span class="text-sm text-gray-600">Type</span>
                <span class="text-sm font-medium text-gray-900">{{ formatType(consultation.type) }}</span>
              </div>
              <div class="flex justify-between items-center">
                <span class="text-sm text-gray-600">Phone</span>
                <span class="text-sm font-medium text-gray-900">{{ consultation.patient?.phone_number || 'N/A' }}</span>
              </div>
              <div class="flex justify-between items-center">
                <span class="text-sm text-gray-600">Requested</span>
                <span class="text-sm font-medium text-gray-900">{{ formatShortDate(consultation.requested_at) }}</span>
              </div>
              <!-- Payment Status -->
              <div class="flex justify-between items-center">
                <span class="text-sm text-gray-600">Payment</span>
                <span v-if="consultation.is_paid" class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">
                  <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                  </svg>
                  Paid
                </span>
                <span v-else-if="isPayLaterPending" class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium bg-orange-100 text-orange-800">
                  <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm1-12a1 1 0 10-2 0v4a1 1 0 00.293.707l2.828 2.829a1 1 0 101.415-1.415L11 9.586V6z" clip-rule="evenodd" />
                  </svg>
                  Pay Later
                </span>
                <span v-else class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium bg-amber-100 text-amber-800">
                  <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm1-12a1 1 0 10-2 0v4a1 1 0 00.293.707l2.828 2.829a1 1 0 101.415-1.415L11 9.586V6z" clip-rule="evenodd" />
                  </svg>
                  Pending
                </span>
              </div>
              <!-- Fee -->
              <div v-if="consultation.consultation_fee" class="flex justify-between items-center">
                <span class="text-sm text-gray-600">Fee</span>
                <span class="text-sm font-medium text-gray-900">₱{{ parseFloat(consultation.consultation_fee).toFixed(2) }}</span>
              </div>
            </div>
          </div>

          <!-- Chief Complaint -->
          <div class="bg-gray-50 rounded-xl p-4">
            <h4 class="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-3">Chief Complaint</h4>
            <p class="text-sm text-gray-700 leading-relaxed">{{ consultation.chief_complaint }}</p>
          </div>

          <!-- Duration of Symptoms -->
          <div v-if="consultation.duration_of_symptoms" class="bg-gray-50 rounded-xl p-4">
            <h4 class="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-3">Duration of Symptoms</h4>
            <p class="text-sm text-gray-700 leading-relaxed">{{ formatDuration(consultation.duration_of_symptoms) }}</p>
          </div>

          <!-- Symptoms -->
          <div v-if="consultation.symptoms" class="bg-gray-50 rounded-xl p-4">
            <h4 class="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-3">Symptoms</h4>
            <p class="text-sm text-gray-700 leading-relaxed">{{ consultation.symptoms }}</p>
          </div>

          <!-- Allergies -->
          <div v-if="consultation.allergies" class="bg-gray-50 rounded-xl p-4">
            <h4 class="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-3">Allergies</h4>
            <div class="flex flex-wrap gap-1.5">
              <span v-for="allergy in consultation.allergies.split(',')" :key="allergy.trim()" class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium" :class="allergy.trim() === 'None' ? 'bg-green-100 text-green-700' : 'bg-red-100 text-red-700'">
                {{ allergy.trim() }}
              </span>
            </div>
          </div>

          <!-- Current Medications -->
          <div v-if="consultation.medications" class="bg-gray-50 rounded-xl p-4">
            <h4 class="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-3">Current Medications</h4>
            <div class="flex flex-wrap gap-1.5">
              <span v-for="med in consultation.medications.split(',')" :key="med.trim()" class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-700">
                {{ med.trim() }}
              </span>
            </div>
          </div>

          <!-- Previous Treatments -->
          <div v-if="consultation.previous_treatments" class="bg-gray-50 rounded-xl p-4">
            <h4 class="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-3">Previous Treatments</h4>
            <p class="text-sm text-gray-700 leading-relaxed">{{ consultation.previous_treatments }}</p>
          </div>

          <!-- Diagnosis Panel -->
          <DiagnosisPanel 
            v-if="['in_progress', 'completed'].includes(consultation.status)"
            :consultation-id="consultation.id"
            :consultation-status="consultation.status"
            :is-dermatologist="true"
          />

          <!-- Images -->
          <div v-if="allConsultationImages.length > 0" class="bg-gray-50 rounded-xl p-4">
            <h4 class="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-3">Images ({{ allConsultationImages.length }})</h4>
            <div class="grid grid-cols-3 gap-2">
              <div v-for="(image, index) in allConsultationImages" :key="image.id" class="relative group cursor-pointer" @click="openImageModal(image)">
                <img :src="`${storageBaseURL}/${image.image_path}`" :alt="`Image ${index + 1}`" class="w-full h-16 object-cover rounded-lg" />
                <div class="absolute inset-0 bg-black bg-opacity-0 group-hover:bg-opacity-30 transition-opacity rounded-lg flex items-center justify-center">
                  <svg class="w-5 h-5 text-white opacity-0 group-hover:opacity-100 transition-opacity" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
                  </svg>
                </div>
              </div>
            </div>
          </div>

          <!-- Timeline -->
          <div class="bg-gray-50 rounded-xl p-4">
            <h4 class="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-3">Timeline</h4>
            <div class="space-y-3">
              <div class="flex items-center gap-3">
                <div class="h-6 w-6 rounded-full bg-blue-100 flex items-center justify-center shrink-0">
                  <svg class="h-3 w-3 text-blue-600" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                  </svg>
                </div>
                <div class="flex-1 min-w-0">
                  <p class="text-xs font-medium text-gray-900">Requested</p>
                  <p class="text-xs text-gray-500 truncate">{{ formatShortDate(consultation.requested_at) }}</p>
                </div>
              </div>
              <div v-if="consultation.assigned_at" class="flex items-center gap-3">
                <div class="h-6 w-6 rounded-full bg-blue-100 flex items-center justify-center shrink-0">
                  <svg class="h-3 w-3 text-blue-600" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                  </svg>
                </div>
                <div class="flex-1 min-w-0">
                  <p class="text-xs font-medium text-gray-900">Accepted</p>
                  <p class="text-xs text-gray-500 truncate">{{ formatShortDate(consultation.assigned_at) }}</p>
                </div>
              </div>
              <div v-if="consultation.started_at" class="flex items-center gap-3">
                <div class="h-6 w-6 rounded-full bg-purple-100 flex items-center justify-center shrink-0">
                  <svg class="h-3 w-3 text-purple-600" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                  </svg>
                </div>
                <div class="flex-1 min-w-0">
                  <p class="text-xs font-medium text-gray-900">Started</p>
                  <p class="text-xs text-gray-500 truncate">{{ formatShortDate(consultation.started_at) }}</p>
                </div>
              </div>
              <div v-if="consultation.completed_at" class="flex items-center gap-3">
                <div class="h-6 w-6 rounded-full bg-green-100 flex items-center justify-center shrink-0">
                  <svg class="h-3 w-3 text-green-600" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                  </svg>
                </div>
                <div class="flex-1 min-w-0">
                  <p class="text-xs font-medium text-gray-900">Completed</p>
                  <p class="text-xs text-gray-500 truncate">{{ formatShortDate(consultation.completed_at) }}</p>
                </div>
              </div>
              <div v-if="consultation.cancelled_at" class="flex items-center gap-3">
                <div class="h-6 w-6 rounded-full bg-red-100 flex items-center justify-center shrink-0">
                  <svg class="h-3 w-3 text-red-600" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
                  </svg>
                </div>
                <div class="flex-1 min-w-0">
                  <p class="text-xs font-medium text-gray-900">Cancelled</p>
                  <p class="text-xs text-gray-500 truncate">{{ formatShortDate(consultation.cancelled_at) }}</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Cancel Modal -->
    <!-- Collect Payment Confirmation Modal -->
    <div v-if="showCollectPaymentConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showCollectPaymentConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">Confirm that you have collected the payment from the patient?</p>
        <div class="flex justify-end gap-3">
          <button @click="showCollectPaymentConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="handleCollectPayment" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">Confirm</button>
        </div>
      </div>
    </div>

    <Teleport to="body">
      <Transition name="modal">
        <div v-if="showCancelModal" class="fixed inset-0 z-50 overflow-y-auto">
          <div class="fixed inset-0 bg-black/30 backdrop-blur-sm" @click="showCancelModal = false"></div>
          <div class="flex min-h-full items-center justify-center p-4">
            <div class="relative bg-white rounded-xl shadow-xl max-w-md w-full p-6 z-10">
              <h3 class="text-lg font-semibold text-gray-900 mb-4">Cancel Consultation</h3>
              <p class="text-sm text-gray-600 mb-4">Please provide a reason for cancellation:</p>
              <textarea v-model="cancelReason" rows="4" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent resize-none" placeholder="Enter cancellation reason..."></textarea>
              <div class="mt-6 flex justify-end gap-3">
                <button @click="showCancelModal = false" class="px-4 py-2 border border-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-50 transition">
                  Cancel
                </button>
                <button @click="cancelConsultation" :disabled="!cancelReason || cancelling" class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white font-medium rounded-lg disabled:opacity-50 disabled:cursor-not-allowed transition">
                  {{ cancelling ? 'Cancelling...' : 'Confirm Cancellation' }}
                </button>
              </div>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>

    <!-- Reject Modal -->
    <Teleport to="body">
      <Transition name="modal">
        <div v-if="showRejectModal" class="fixed inset-0 z-50 overflow-y-auto">
          <div class="fixed inset-0 bg-black/30 backdrop-blur-sm" @click="showRejectModal = false"></div>
          <div class="flex min-h-full items-center justify-center p-4">
            <div class="relative bg-white rounded-xl shadow-xl max-w-md w-full p-6 z-10">
              <h3 class="text-lg font-semibold text-gray-900 mb-4">
                {{ consultation?.is_paid ? 'Decline Consultation' : 'Reject Unpaid Consultation' }}
              </h3>
              <p class="text-sm text-gray-600 mb-4">
                {{ consultation?.is_paid 
                  ? 'Please provide a reason for declining this consultation:' 
                  : 'This consultation has not been paid. You can reject it with a reason:' 
                }}
              </p>
              <div class="space-y-2 mb-3">
                <label
                  v-for="option in rejectReasonOptions"
                  :key="option"
                  class="flex items-start gap-2 p-2 rounded-lg border cursor-pointer transition"
                  :class="selectedRejectReason === option ? 'border-red-400 bg-red-50' : 'border-gray-200 hover:bg-gray-50'"
                >
                  <input type="radio" :value="option" v-model="selectedRejectReason" class="mt-0.5 text-red-600 focus:ring-red-500" />
                  <span class="text-sm text-gray-700">{{ option }}</span>
                </label>
              </div>
              <textarea v-if="selectedRejectReason === 'Other (specify below)'" v-model="rejectReason" rows="3" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent resize-none" placeholder="Enter reason for declining..."></textarea>
              <div class="mt-6 flex justify-end gap-3">
                <button @click="showRejectModal = false" class="px-4 py-2 border border-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-50 transition">
                  Cancel
                </button>
                <button @click="rejectConsultation" :disabled="!finalRejectReason || rejecting" class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white font-medium rounded-lg disabled:opacity-50 disabled:cursor-not-allowed transition">
                  {{ rejecting ? 'Rejecting...' : 'Confirm Rejection' }}
                </button>
              </div>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>

    <!-- Image Modal -->
    <Teleport to="body">
      <Transition name="modal">
        <div v-if="selectedImage" class="fixed inset-0 z-50 overflow-y-auto">
          <div class="fixed inset-0 bg-black/80 backdrop-blur-sm" @click="selectedImage = null"></div>
          <div class="flex min-h-full items-center justify-center p-4">
            <div class="relative bg-white rounded-xl shadow-xl max-w-4xl w-full p-4 z-10">
              <button @click="selectedImage = null" class="absolute top-4 right-4 text-gray-400 hover:text-gray-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                </svg>
              </button>
              <img :src="`${storageBaseURL}/${selectedImage.image_path}`" alt="Consultation image" class="w-full h-auto rounded-lg" />
              <div v-if="selectedImage.body_part || selectedImage.notes" class="mt-4">
                <p v-if="selectedImage.body_part" class="text-sm text-gray-600"><strong>Body Part:</strong> {{ selectedImage.body_part }}</p>
                <p v-if="selectedImage.notes" class="text-sm text-gray-600 mt-2"><strong>Notes:</strong> {{ selectedImage.notes }}</p>
              </div>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>

    <!-- Recommendation Modal -->
    <Teleport to="body">
      <Transition name="modal">
        <div v-if="showRecommendModal" class="fixed inset-0 z-50 overflow-y-auto">
          <div class="fixed inset-0 bg-black/30 backdrop-blur-sm" @click="showRecommendModal = false"></div>
          <div class="flex min-h-full items-center justify-center p-4">
            <div class="relative bg-white rounded-xl shadow-xl max-w-2xl w-full p-6 z-10">
              <h3 class="text-lg font-semibold text-gray-900 mb-4">Recommend a Product or Service</h3>
              
              <!-- Type Toggle -->
              <div class="flex gap-2 mb-4">
                <button 
                  @click="recommendationType = 'product'; loadRecommendations()"
                  :class="[
                    'flex-1 py-2 px-4 rounded-lg font-medium transition',
                    recommendationType === 'product' 
                      ? 'bg-purple-600 text-white' 
                      : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
                  ]"
                >
                  Products
                </button>
                <button 
                  @click="recommendationType = 'service'; loadRecommendations()"
                  :class="[
                    'flex-1 py-2 px-4 rounded-lg font-medium transition',
                    recommendationType === 'service' 
                      ? 'bg-purple-600 text-white' 
                      : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
                  ]"
                >
                  Services
                </button>
              </div>

              <!-- Search -->
              <div class="mb-4">
                <input 
                  v-model="recommendationSearch"
                  @input="loadRecommendations"
                  type="text" 
                  placeholder="Search..."
                  class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500"
                />
              </div>

              <!-- Items List -->
              <div class="max-h-64 overflow-y-auto border border-gray-200 rounded-lg mb-4">
                <div v-if="loadingRecommendations" class="p-8 text-center text-gray-500">
                  Loading...
                </div>
                <div v-else-if="(recommendationType === 'product' ? products : services).length === 0" class="p-8 text-center text-gray-500">
                  No {{ recommendationType === 'product' ? 'products' : 'services' }} found
                </div>
                <div v-else class="divide-y divide-gray-100">
                  <div 
                    v-for="item in (recommendationType === 'product' ? products : services)" 
                    :key="item.id"
                    @click="selectRecommendation(item)"
                    :class="[
                      'flex items-center gap-4 p-3 cursor-pointer transition',
                      selectedRecommendation?.id === item.id 
                        ? 'bg-purple-50 border-l-4 border-purple-600' 
                        : 'hover:bg-gray-50'
                    ]"
                  >
                    <div v-if="recommendationType === 'product' && item.image_url" class="w-12 h-12 rounded-lg overflow-hidden bg-gray-100 shrink-0">
                      <img :src="`${storageBaseURL}/${item.image_url}`" :alt="item.name" class="w-full h-full object-cover" />
                    </div>
                    <div v-else class="w-12 h-12 rounded-lg bg-gray-100 flex items-center justify-center shrink-0">
                      <svg class="w-6 h-6 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path v-if="recommendationType === 'product'" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4" />
                        <path v-else stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z" />
                      </svg>
                    </div>
                    <div class="flex-1 min-w-0">
                      <p class="font-medium text-gray-900 truncate">{{ item.name }}</p>
                      <p class="text-sm text-gray-500 truncate">{{ item.description || 'No description' }}</p>
                    </div>
                    <div class="text-right shrink-0">
                      <p class="font-semibold text-purple-600">₱{{ parseFloat(item.price || 0).toFixed(2) }}</p>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Selected Item Preview -->
              <div v-if="selectedRecommendation" class="bg-purple-50 rounded-lg p-4 mb-4">
                <p class="text-sm text-purple-600 font-medium mb-1">Selected {{ recommendationType }}:</p>
                <p class="font-semibold text-gray-900">{{ selectedRecommendation.name }}</p>
                <p class="text-purple-600 font-medium">₱{{ parseFloat(selectedRecommendation.price || 0).toFixed(2) }}</p>
              </div>

              <!-- Optional Message -->
              <div class="mb-4">
                <label class="block text-sm font-medium text-gray-700 mb-2">Add a message (optional)</label>
                <textarea 
                  v-model="recommendationMessage"
                  rows="2"
                  class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 resize-none"
                  placeholder="e.g., I recommend this for your skin type..."
                ></textarea>
              </div>

              <!-- Actions -->
              <div class="flex justify-end gap-3">
                <button 
                  @click="showRecommendModal = false" 
                  class="px-4 py-2 border border-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-50 transition"
                >
                  Cancel
                </button>
                <button 
                  @click="sendRecommendation" 
                  :disabled="!selectedRecommendation || sendingRecommendation"
                  class="px-4 py-2 bg-amber-500 hover:bg-amber-600 text-white font-medium rounded-lg disabled:opacity-50 disabled:cursor-not-allowed transition flex items-center gap-2"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0 00.95.69h4.915c.969 0 1.371 1.24.588 1.81l-3.976 2.888a1 1 0 00-.363 1.118l1.518 4.674c.3.922-.755 1.688-1.538 1.118l-3.976-2.888a1 1 0 00-1.176 0l-3.976 2.888c-.783.57-1.838-.197-1.538-1.118l1.518-4.674a1 1 0 00-.363-1.118l-3.976-2.888c-.784-.57-.38-1.81.588-1.81h4.914a1 1 0 00.951-.69l1.519-4.674z" />
                  </svg>
                  {{ sendingRecommendation ? 'Sending...' : 'Send Recommendation' }}
                </button>
              </div>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>

    <!-- Reschedule Modal -->
    <Teleport to="body">
      <Transition name="modal">
        <div v-if="showRescheduleModal" class="fixed inset-0 z-50 overflow-y-auto">
          <div class="fixed inset-0 bg-black/30 backdrop-blur-sm" @click="showRescheduleModal = false"></div>
          <div class="flex min-h-full items-center justify-center p-4">
            <div class="relative bg-white rounded-xl shadow-xl max-w-lg w-full p-6 z-10">
              <button @click="showRescheduleModal = false" class="absolute top-4 right-4 text-gray-400 hover:text-gray-600">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                </svg>
              </button>
              <h3 class="text-lg font-semibold text-gray-900 mb-4">Reschedule Consultation</h3>

              <!-- Date Selection -->
              <div class="mb-4">
                <label class="block text-sm font-medium text-gray-700 mb-2">Select New Date</label>
                <div v-if="loadingRescheduleDates" class="flex justify-center py-4">
                  <div class="animate-spin rounded-full h-6 w-6 border-b-2 border-blue-600"></div>
                </div>
                <div v-else class="flex gap-2 overflow-x-auto pb-2">
                  <button
                    v-for="dateObj in rescheduleAvailableDates.slice(0, 14)"
                    :key="dateObj.date"
                    type="button"
                    @click="selectRescheduleDate(dateObj)"
                    :class="rescheduleDate === dateObj.date ? 'bg-blue-600 text-white border-blue-600' : 'bg-white text-gray-700 border-gray-200 hover:border-blue-300'"
                    class="flex-shrink-0 px-3 py-2 border-2 rounded-lg text-center transition-colors min-w-[75px]"
                  >
                    <p class="text-xs font-medium" :class="rescheduleDate === dateObj.date ? 'text-blue-100' : 'text-gray-500'">{{ new Date(dateObj.date).toLocaleDateString('en-PH', { weekday: 'short' }) }}</p>
                    <p class="text-lg font-bold">{{ new Date(dateObj.date).getDate() }}</p>
                    <p class="text-xs" :class="rescheduleDate === dateObj.date ? 'text-blue-200' : 'text-gray-400'">{{ new Date(dateObj.date).toLocaleDateString('en-PH', { month: 'short' }) }}</p>
                  </button>
                </div>
              </div>

              <!-- Time Slots -->
              <div v-if="rescheduleDate" class="mb-4">
                <label class="block text-sm font-medium text-gray-700 mb-2">Select Time</label>
                <div class="grid grid-cols-4 gap-2">
                  <button
                    v-for="slot in rescheduleAvailableSlots"
                    :key="slot"
                    type="button"
                    @click="rescheduleTime = slot"
                    :class="rescheduleTime === slot ? 'bg-blue-600 text-white border-blue-600' : 'bg-white text-gray-700 border-gray-200 hover:border-blue-300'"
                    class="px-2 py-2 border-2 rounded-lg text-sm font-medium transition-colors"
                  >
                    {{ formatSlotTime(slot) }}
                  </button>
                </div>
              </div>

              <!-- Reason -->
              <div class="mb-4">
                <label class="block text-sm font-medium text-gray-700 mb-2">Reason (optional)</label>
                <textarea
                  v-model="rescheduleReason"
                  rows="2"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent resize-none text-sm"
                  placeholder="Let the patient know why..."
                ></textarea>
              </div>

              <!-- Actions -->
              <div class="flex gap-3">
                <button
                  @click="showRescheduleModal = false"
                  class="flex-1 px-4 py-2.5 border border-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-50"
                >
                  Cancel
                </button>
                <button
                  @click="submitReschedule"
                  :disabled="rescheduling || !rescheduleDate || !rescheduleTime"
                  class="flex-1 px-4 py-2.5 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 disabled:opacity-50"
                >
                  {{ rescheduling ? 'Rescheduling...' : 'Confirm Reschedule' }}
                </button>
              </div>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>

    <!-- Incoming Call Overlay -->
    <Teleport to="body">
      <div v-if="incomingCall" class="fixed inset-0 bg-black/70 z-[60] flex items-center justify-center">
        <div class="bg-white rounded-2xl p-8 text-center max-w-sm mx-4 shadow-2xl">
          <div class="h-20 w-20 rounded-full bg-gradient-to-br from-green-500 to-green-600 flex items-center justify-center mx-auto mb-4 animate-bounce">
            <svg class="h-10 w-10 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
            </svg>
          </div>
          <h3 class="text-lg font-semibold text-gray-900">{{ incomingCall.callerName || 'Patient' }}</h3>
          <p class="text-gray-500 mt-1">Incoming video call...</p>
          <div class="flex items-center justify-center gap-6 mt-6">
            <button @click="handleRejectCall" class="p-4 bg-red-600 text-white rounded-full hover:bg-red-700 shadow-lg">
              <svg class="h-7 w-7" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
            <button @click="handleAcceptCall" class="p-4 bg-green-600 text-white rounded-full hover:bg-green-700 shadow-lg animate-pulse">
              <svg class="h-7 w-7" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
              </svg>
            </button>
          </div>
        </div>
      </div>
    </Teleport>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, nextTick, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { consultationService } from '@/services'
import api from '@/services/api'
import { productsApi } from '@/services/products'
import { servicesApi } from '@/services/services'
import { useToast } from '@/composables/useToast'
import { useAuthStore } from '@/stores/auth'
import { useVideoCall } from '@/composables/useVideoCall'
import DiagnosisPanel from '@/components/DiagnosisPanel.vue'

const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()
const { success: showSuccess, error: showError } = useToast()
const { connectSocket, incomingCall, acceptCall, rejectCall, disconnectSocket } = useVideoCall()

const consultation = ref(null)
const loading = ref(false)
const showCancelModal = ref(false)
const showRejectModal = ref(false)
const showCollectPaymentConfirm = ref(false)
const showInfoPanel = ref(window.innerWidth >= 1024)
const cancelReason = ref('')
const rejectReason = ref('')
const selectedRejectReason = ref('')
const rejectReasonOptions = [
  'Payment not received within 24 hours',
  'Condition requires an in-person consultation',
  'Outside my area of specialization',
  'Schedule unavailable at the requested time',
  'Incomplete or unclear patient information',
  'Other (specify below)',
]
const finalRejectReason = computed(() => {
  if (selectedRejectReason.value === 'Other (specify below)') return rejectReason.value.trim()
  return selectedRejectReason.value
})
const cancelling = ref(false)
const rejecting = ref(false)
const accepting = ref(false)
const completing = ref(false)
const reopening = ref(false)
const selectedImage = ref(null)

// Chat state
const messages = ref([])
const newMessage = ref('')
const loadingMessages = ref(false)
const sendingMessage = ref(false)
const messagesContainer = ref(null)
const chatImageModal = ref(null)
let messagePollingInterval = null

// Pay Later state
const collectingPayment = ref(false)

// Reschedule state
const showRescheduleModal = ref(false)
const rescheduling = ref(false)
const rescheduleDate = ref('')
const rescheduleTime = ref('')
const rescheduleReason = ref('')
const rescheduleAvailableDates = ref([])
const rescheduleAvailableSlots = ref([])
const loadingRescheduleDates = ref(false)
const loadingRescheduleSlots = ref(false)
const countdownText = ref('')
let countdownInterval = null

// Recommendation state
const showRecommendModal = ref(false)
const recommendationType = ref('product') // 'product' or 'service'
const recommendationSearch = ref('')
const products = ref([])
const services = ref([])
const loadingRecommendations = ref(false)
const selectedRecommendation = ref(null)
const recommendationMessage = ref('')
const sendingRecommendation = ref(false)

const storageBaseURL = import.meta.env.VITE_STORAGE_BASE_URL || 'http://127.0.0.1:8000/storage'

// All images: consultation record images + chat message images
const allConsultationImages = computed(() => {
  const c = consultation.value
  if (!c) return []
  return c.all_images || c.images || []
})

// Pay Later computed
const isPayLaterPending = computed(() => {
  const c = consultation.value
  if (!c) return false
  return ['pay_later', 'cash'].includes(c.payment_method) && !c.is_paid && c.status === 'in_progress'
})

// Computed properties for chat
const isChatVisible = computed(() => {
  return consultation.value && ['pending', 'assigned', 'in_progress', 'completed'].includes(consultation.value.status)
})

const isChatOpen = computed(() => {
  return consultation.value
    && consultation.value.status === 'in_progress'
    && !consultation.value.is_scheduled_waiting
})

const isScheduledWaiting = computed(() => {
  return consultation.value?.is_scheduled_waiting === true
})

const isScheduledDateFuture = computed(() => {
  if (!consultation.value?.scheduled_at) return false
  const scheduledDate = new Date(consultation.value.scheduled_at)
  return scheduledDate > new Date()
})

const groupedMessages = computed(() => {
  const groups = {}
  messages.value.forEach(message => {
    const date = new Date(message.created_at).toLocaleDateString()
    if (!groups[date]) {
      groups[date] = []
    }
    groups[date].push(message)
  })
  return groups
})

const isOwnMessage = (message) => {
  return message.sender_id === authStore.user?.id
}

const formatMessageDate = (dateString) => {
  const date = new Date(dateString)
  const today = new Date()
  const yesterday = new Date(today)
  yesterday.setDate(yesterday.getDate() - 1)

  if (date.toDateString() === today.toDateString()) {
    return 'Today'
  } else if (date.toDateString() === yesterday.toDateString()) {
    return 'Yesterday'
  } else {
    return date.toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' })
  }
}

const formatMessageTime = (dateString) => {
  return new Date(dateString).toLocaleTimeString('en-US', { hour: '2-digit', minute: '2-digit' })
}

// Computed properties for permissions (simplified - should check actual user role)
const canAcceptConsultation = computed(() => {
  // TODO: Check if current user is a dermatologist
  return true
})

const canStartConsultation = computed(() => {
  // TODO: Check if current user is the assigned dermatologist
  return true
})

const canCompleteConsultation = computed(() => {
  // TODO: Check if current user is the assigned dermatologist
  return true
})

const canCancelConsultation = computed(() => {
  // TODO: Check if current user is patient or dermatologist
  return consultation.value?.status !== 'completed' && consultation.value?.status !== 'cancelled'
})

const getStatusBadgeClass = (status) => {
  const classes = {
    pending: 'bg-yellow-100 text-yellow-800 border border-yellow-200',
    assigned: 'bg-blue-100 text-blue-800 border border-blue-200',
    in_progress: 'bg-purple-100 text-purple-800 border border-purple-200',
    completed: 'bg-green-100 text-green-800 border border-green-200',
    cancelled: 'bg-red-100 text-red-800 border border-red-200'
  }
  return classes[status] || 'bg-gray-100 text-gray-800 border border-gray-200'
}

const getStatusDotClass = (status) => {
  const classes = {
    pending: 'bg-yellow-600',
    assigned: 'bg-blue-600',
    in_progress: 'bg-purple-600',
    completed: 'bg-green-600',
    cancelled: 'bg-red-600'
  }
  return classes[status] || 'bg-gray-600'
}

const formatStatus = (status) => {
  if (!status) return 'Unknown'
  return status.split('_').map(word => word.charAt(0).toUpperCase() + word.slice(1)).join(' ')
}

const formatType = (type) => {
  if (!type) return ''
  return type.split('_').map(word => word.charAt(0).toUpperCase() + word.slice(1)).join(' ')
}

const getTypeBadgeClass = (type) => {
  const classes = { online_chat: 'bg-blue-100 text-blue-800', online_video: 'bg-purple-100 text-purple-800', in_person: 'bg-green-100 text-green-800' }
  return classes[type] || 'bg-gray-100 text-gray-800'
}

const formatConsultationType = (type) => {
  const labels = { online_chat: 'Online Chat', online_video: 'Video Call', in_person: 'In-Person' }
  return labels[type] || type || ''
}

const formatDate = (dateString) => {
  const date = new Date(dateString)
  return new Intl.DateTimeFormat('en-US', {
    month: 'short',
    day: 'numeric',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  }).format(date)
}

const formatDuration = (val) => {
  const map = {
    'less_than_week': 'Less than a week',
    '1_2_weeks': '1-2 weeks',
    '1_month': 'About a month',
    '1_3_months': '1-3 months',
    '3_6_months': '3-6 months',
    'more_than_6_months': 'More than 6 months',
  }
  return map[val] || val
}

const formatShortDate = (dateString) => {
  const date = new Date(dateString)
  return new Intl.DateTimeFormat('en-US', {
    month: 'short',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  }).format(date)
}

const formatScheduledDate = (dateString) => {
  const date = new Date(dateString)
  return new Intl.DateTimeFormat('en-US', {
    month: 'long',
    day: 'numeric',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
    timeZone: 'Asia/Manila'
  }).format(date)
}

const getInitials = (name) => {
  return name
    .split(' ')
    .map(word => word[0])
    .join('')
    .toUpperCase()
    .substring(0, 2)
}

const openImageModal = (image) => {
  selectedImage.value = image
}

const openChatImageModal = (message) => {
  chatImageModal.value = message
}

// Chat methods
const fetchMessages = async () => {
  if (!consultation.value) return
  
  loadingMessages.value = true
  try {
    const response = await consultationService.getMessages(consultation.value.id)
    if (response.success) {
      messages.value = response.data
      await nextTick()
      scrollToBottom()
    }
  } catch (error) {
    console.error('Error fetching messages:', error)
  } finally {
    loadingMessages.value = false
  }
}

const refreshMessages = async () => {
  if (!consultation.value || loadingMessages.value) return
  
  loadingMessages.value = true
  try {
    const response = await consultationService.getMessages(consultation.value.id)
    if (response.success) {
      const hadNewMessages = response.data.length !== messages.value.length
      messages.value = response.data
      if (hadNewMessages) {
        await nextTick()
        scrollToBottom()
      }
    }
  } catch (error) {
    console.error('Error refreshing messages:', error)
  } finally {
    loadingMessages.value = false
  }
}

const sendMessage = async () => {
  const text = newMessage.value.trim()
  if (!text || sendingMessage.value) return

  sendingMessage.value = true
  try {
    const response = await consultationService.sendMessage(consultation.value.id, text)
    if (response.success) {
      messages.value.push(response.data)
      newMessage.value = ''
      await nextTick()
      scrollToBottom()
    }
  } catch (error) {
    console.error('Error sending message:', error)
    showError('Failed to send message')
  } finally {
    sendingMessage.value = false
  }
}

const handleImageSelect = async (event) => {
  const file = event.target.files?.[0]
  if (!file) return

  sendingMessage.value = true
  try {
    const response = await consultationService.sendImageMessage(consultation.value.id, file)
    if (response.success) {
      messages.value.push(response.data)
      await nextTick()
      scrollToBottom()
    }
  } catch (error) {
    console.error('Error sending image:', error)
    showError('Failed to send image')
  } finally {
    sendingMessage.value = false
    event.target.value = '' // Reset file input
  }
}

// Recommendation functions
const loadRecommendations = async () => {
  loadingRecommendations.value = true
  try {
    if (recommendationType.value === 'product') {
      const response = await productsApi.getProducts({ search: recommendationSearch.value, limit: 20 })
      products.value = response.data?.data || response.data || []
    } else {
      const response = await servicesApi.getServices({ search: recommendationSearch.value, limit: 20 })
      services.value = response.data?.data || response.data || []
    }
  } catch (error) {
    console.error('Error loading recommendations:', error)
    showError('Failed to load items')
  } finally {
    loadingRecommendations.value = false
  }
}

const openRecommendModal = () => {
  showRecommendModal.value = true
  selectedRecommendation.value = null
  recommendationMessage.value = ''
  loadRecommendations()
}

const selectRecommendation = (item) => {
  selectedRecommendation.value = item
}

const sendRecommendation = async () => {
  if (!selectedRecommendation.value || sendingRecommendation.value) return

  sendingRecommendation.value = true
  try {
    const payload = {
      message: recommendationMessage.value || null
    }
    
    if (recommendationType.value === 'product') {
      payload.productId = selectedRecommendation.value.id
    } else {
      payload.serviceId = selectedRecommendation.value.id
    }

    const response = await consultationService.sendRecommendation(consultation.value.id, payload)
    if (response.success) {
      messages.value.push(response.data)
      showRecommendModal.value = false
      selectedRecommendation.value = null
      recommendationMessage.value = ''
      await nextTick()
      scrollToBottom()
      showSuccess('Recommendation sent!')
    }
  } catch (error) {
    console.error('Error sending recommendation:', error)
    showError('Failed to send recommendation')
  } finally {
    sendingRecommendation.value = false
  }
}

const scrollToBottom = () => {
  if (messagesContainer.value) {
    messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
  }
}

const startMessagePolling = () => {
  if (messagePollingInterval) return
  messagePollingInterval = setInterval(() => {
    if (isChatOpen.value) {
      refreshMessages()
    } else if (isScheduledWaiting.value) {
      fetchConsultation(false)
    }
  }, 1000) // Poll every 1 second
}

const stopMessagePolling = () => {
  if (messagePollingInterval) {
    clearInterval(messagePollingInterval)
    messagePollingInterval = null
  }
}

const fetchConsultation = async (showLoading = true) => {
  if (showLoading) loading.value = true
  try {
    const response = await consultationService.getConsultation(route.params.id)
    if (response.success) {
      consultation.value = response.data
    }
  } catch (error) {
    console.error('Error fetching consultation:', error)
    if (error.friendlyMessage) {
      showError(error.friendlyMessage, { title: error.friendlyTitle })
    }
    router.push('/consultations')
  } finally {
    if (showLoading) loading.value = false
  }
}

const startConsultation = async () => {
  try {
    const response = await consultationService.startConsultation(consultation.value.id)
    if (response.success) {
      showSuccess('Consultation started successfully')
      await fetchConsultation()
    }
  } catch (error) {
    console.error('Error starting consultation:', error)
    if (error.friendlyMessage) {
      showError(error.friendlyMessage, { title: error.friendlyTitle })
    }
  }
}

const handleCollectPayment = async () => {
  showCollectPaymentConfirm.value = false
  collectingPayment.value = true
  try {
    const response = await consultationService.collectPayment(consultation.value.id)
    if (response.success) {
      showSuccess('Payment collected successfully')
      await fetchConsultation()
    }
  } catch (error) {
    console.error('Error collecting payment:', error)
    showError(error.response?.data?.message || error.friendlyMessage || 'Failed to collect payment')
  } finally {
    collectingPayment.value = false
  }
}

const completeConsultation = async () => {
  completing.value = true
  try {
    const response = await consultationService.completeConsultation(consultation.value.id)
    if (response.success) {
      showSuccess('Consultation closed successfully')
      await fetchConsultation()
    }
  } catch (error) {
    console.error('Error completing consultation:', error)
    if (error.friendlyMessage) {
      showError(error.friendlyMessage, { title: error.friendlyTitle })
    }
  } finally {
    completing.value = false
  }
}

const reopenConsultation = async () => {
  reopening.value = true
  try {
    const response = await consultationService.reopenConsultation(consultation.value.id)
    if (response.success) {
      showSuccess('Consultation reopened. Chat is now active.')
      await fetchConsultation()
      // Fetch messages and start polling
      await fetchMessages()
      startMessagePolling()
    }
  } catch (error) {
    console.error('Error reopening consultation:', error)
    if (error.friendlyMessage) {
      showError(error.friendlyMessage, { title: error.friendlyTitle })
    }
  } finally {
    reopening.value = false
  }
}

// Reschedule functions
const openRescheduleModal = async () => {
  showRescheduleModal.value = true
  rescheduleDate.value = ''
  rescheduleTime.value = ''
  rescheduleReason.value = ''
  await loadRescheduleDates()
}

const loadRescheduleDates = async () => {
  loadingRescheduleDates.value = true
  try {
    const response = await api.get('/schedule')
    if (response.data.success) {
      // Build available dates from dermatologist's own schedule
      const schedules = response.data.data || []
      const activeByDay = {}
      schedules.forEach(s => {
        if (s.is_active) activeByDay[s.day_of_week] = s
      })

      const dates = []
      const start = new Date()
      start.setDate(start.getDate() + 1) // Start from tomorrow
      for (let i = 0; i < 30; i++) {
        const d = new Date(start)
        d.setDate(d.getDate() + i)
        const dow = d.getDay()
        if (activeByDay[dow]) {
          dates.push({
            date: d.toISOString().split('T')[0],
            schedule: activeByDay[dow]
          })
        }
      }
      rescheduleAvailableDates.value = dates
    }
  } catch (err) {
    console.error('Failed to load schedule:', err)
  } finally {
    loadingRescheduleDates.value = false
  }
}

const selectRescheduleDate = (dateObj) => {
  rescheduleDate.value = dateObj.date
  rescheduleTime.value = ''
  // Generate time slots from the schedule
  const schedule = dateObj.schedule
  const slots = []
  const [sh, sm] = schedule.start_time.split(':').map(Number)
  const [eh, em] = schedule.end_time.split(':').map(Number)
  const duration = schedule.slot_duration_minutes || 30
  let current = sh * 60 + sm
  const end = eh * 60 + em
  while (current < end) {
    const h = Math.floor(current / 60)
    const m = current % 60
    slots.push(`${String(h).padStart(2, '0')}:${String(m).padStart(2, '0')}`)
    current += duration
  }
  rescheduleAvailableSlots.value = slots
}

const formatSlotTime = (time) => {
  const [h, m] = time.split(':')
  const hour = parseInt(h)
  const ampm = hour >= 12 ? 'PM' : 'AM'
  const h12 = hour % 12 || 12
  return `${h12}:${m} ${ampm}`
}

const submitReschedule = async () => {
  if (!rescheduleDate.value || !rescheduleTime.value) return
  rescheduling.value = true
  try {
    const response = await api.post(`/consultations/${consultation.value.id}/reschedule`, {
      scheduled_at: `${rescheduleDate.value} ${rescheduleTime.value}:00`,
      reason: rescheduleReason.value || null
    })
    if (response.data.success) {
      showSuccess(response.data.message)
      showRescheduleModal.value = false
      await fetchConsultation()
    }
  } catch (err) {
    const msg = err.response?.data?.message || 'Failed to reschedule'
    showError(msg)
  } finally {
    rescheduling.value = false
  }
}

function updateCountdown() {
  if (!consultation.value?.scheduled_at) return
  const scheduled = new Date(consultation.value.scheduled_at)
  const now = new Date()
  const diff = scheduled - now
  if (diff <= 0) {
    countdownText.value = 'Starting now...'
    // Refresh once, in the background. A foreground refresh flips `loading`,
    // which swaps the whole page for the spinner and unmounts DiagnosisPanel —
    // wiping any diagnosis or prescription the dermatologist is still typing.
    // The countdown has nothing left to count, so stop the timer as well;
    // otherwise this branch re-fires every 30s for the rest of the session.
    if (countdownInterval) {
      clearInterval(countdownInterval)
      countdownInterval = null
    }
    fetchConsultation(false)
    return
  }
  const days = Math.floor(diff / 86400000)
  const hours = Math.floor((diff % 86400000) / 3600000)
  const minutes = Math.floor((diff % 3600000) / 60000)
  if (days > 0) countdownText.value = `${days}d ${hours}h ${minutes}m remaining`
  else if (hours > 0) countdownText.value = `${hours}h ${minutes}m remaining`
  else countdownText.value = `${minutes}m remaining`
}

const acceptConsultation = async () => {
  accepting.value = true
  try {
    // Accept the consultation - backend will use the pre-selected dermatologist
    // or the current authenticated user
    const response = await consultationService.assignConsultation(consultation.value.id)
    if (response.success) {
      showSuccess('Consultation accepted successfully')
      await fetchConsultation()
    }
  } catch (error) {
    console.error('Error accepting consultation:', error)
    if (error.friendlyMessage) {
      showError(error.friendlyMessage, { title: error.friendlyTitle })
    }
  } finally {
    accepting.value = false
  }
}

const cancelConsultation = async () => {
  if (!cancelReason.value) return

  cancelling.value = true
  try {
    const response = await consultationService.cancelConsultation(consultation.value.id, cancelReason.value)
    if (response.success) {
      showSuccess('Consultation cancelled successfully')
      showCancelModal.value = false
      cancelReason.value = ''
      await fetchConsultation()
    }
  } catch (error) {
    console.error('Error cancelling consultation:', error)
    if (error.friendlyMessage) {
      showError(error.friendlyMessage, { title: error.friendlyTitle })
    }
  } finally {
    cancelling.value = false
  }
}

const rejectConsultation = async () => {
  if (!finalRejectReason.value) return

  rejecting.value = true
  try {
    const response = await consultationService.rejectConsultation(consultation.value.id, finalRejectReason.value)
    if (response.success) {
      showSuccess('Consultation rejected')
      showRejectModal.value = false
      rejectReason.value = ''
      selectedRejectReason.value = ''
      await fetchConsultation()
    }
  } catch (error) {
    console.error('Error rejecting consultation:', error)
    if (error.friendlyMessage) {
      showError(error.friendlyMessage, { title: error.friendlyTitle })
    }
  } finally {
    rejecting.value = false
  }
}

function handleAcceptCall() {
  const call = incomingCall.value
  const consultationId = call?.consultationId || route.params.id
  const callerId = call?.callerId
  router.push(`/consultations/${consultationId}/video-call?accept=true&callerId=${callerId}`)
}

function handleRejectCall() {
  rejectCall()
}

onMounted(async () => {
  await fetchConsultation()
  if (isChatVisible.value) {
    await fetchMessages()
    if (isChatOpen.value || isScheduledWaiting.value) {
      startMessagePolling()
    }
  }
  // Countdown timer for scheduled consultations
  updateCountdown()
  countdownInterval = setInterval(updateCountdown, 30000)
  // Connect to signaling server for incoming call notifications
  if (authStore.token) {
    connectSocket(authStore.token)
  }
})

onUnmounted(() => {
  stopMessagePolling()
  if (countdownInterval) {
    clearInterval(countdownInterval)
  }
})

// Watch for status changes to start/stop polling
watch(() => consultation.value?.status, (newStatus) => {
  if (['assigned', 'in_progress'].includes(newStatus)) {
    startMessagePolling()
  } else {
    stopMessagePolling()
  }
})
</script>

<style scoped>
.modal-enter-active,
.modal-leave-active {
  transition: opacity 0.3s ease;
}

.modal-enter-from,
.modal-leave-to {
  opacity: 0;
}
</style>

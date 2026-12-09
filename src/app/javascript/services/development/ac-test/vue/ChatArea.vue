<script setup lang="ts">
import { useChat } from '../vue-hook/useChat';

const props = defineProps<{
  room: string;
}>();

const chat = useChat(props.room);
</script>

<template>
  <div>
    <div>
      <input
        type="text"
        class="app-form-input"
        style="max-width: 30rem"
        v-model="chat.message.value"
        placeholder="Message"
        @keydown="chat.onKeydown"
      />

      <button
        @click="chat.sendMessage()"
        class="app-btn-primary w-auto ml-2 mt-2"
      >
        Send
      </button>
    </div>

    <div class="h-72 my-5 overflow-y-scroll border-2">
      <ul>
        <li
          v-for="(msg, index) in chat.reversedMessages.value"
          :key="index"
          class="p-1"
        >
          {{ msg.message }}
          <span class="ml-3 text-sm text-gray-500">
            by {{ msg.user.name }} ({{ msg.user.id }})
          </span>
        </li>
      </ul>
    </div>
  </div>
</template>

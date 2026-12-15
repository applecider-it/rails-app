<script setup lang="ts">
import { useChat } from '../vue-hook/useChat';

const props = defineProps<{
  room: string;
}>();

const chat = useChat(props.room);

const { message, onKeydown, reversedMessages, sendMessage } = chat.send;
const { userList } = chat.users;

// ref用に展開
const { inputRef } = chat.send;
</script>

<template>
  <div>
    <div class="flex flex-wrap gap-3">
      <input
        ref="inputRef"
        type="text"
        class="app-form-input"
        style="max-width: 30rem"
        v-model="message"
        placeholder="Message"
        @keydown="onKeydown"
      />

      <button @click="sendMessage" class="app-btn-primary">Send</button>
    </div>

    <div
      class="h-72 my-5 overflow-y-scroll border p-3 border-cyan-600 shadow-xl"
    >
      <ul class="space-y-3">
        <li v-for="(msg, index) in reversedMessages" :key="index">
          {{ msg.message }}
          <span class="ml-3 text-sm text-gray-500">
            by {{ msg.user.name }}
          </span>
        </li>
      </ul>
    </div>

    <div class="mt-7">
      <div class="text-sm">ユーザー</div>
      <div
        class="border border-red-200 p-2 h-40 mt-2 overflow-y-scroll shadow-xl"
      >
        <ul class="space-y-3">
          <li v-for="(user, index) in userList" :key="index">
            {{ user.name }}
          </li>
        </ul>
      </div>
    </div>
  </div>
</template>

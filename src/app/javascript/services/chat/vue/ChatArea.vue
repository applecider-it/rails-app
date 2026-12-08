<script setup lang="ts">
import { ref, computed, onMounted, nextTick } from 'vue';

import { showToast, setIsLoading } from '@/services/ui/message';

import { ChatMessage, PusherUser } from '../types';
import type ChatClient from '../ChatClient';

const props = defineProps<{
  chatClient: ChatClient;
}>();

const message = ref<string>('');
const messages = ref<ChatMessage[]>([]);
const userList = ref<PusherUser[]>([]);
const inputRef = ref<HTMLInputElement | null>(null);

/** 逆順メッセージ */
const reversedMessages = computed<ChatMessage[]>(() => {
  return [...messages.value].reverse();
});

/** Enterキー */
const onKeydown = (e: KeyboardEvent): void => {
  if (e.key === 'Enter') sendMessage();
};

/** メッセージ送信 */
const sendMessage = async () => {
  setIsLoading(true);
  try {
    await props.chatClient.sendMessage(message.value.trim());
    message.value = '';

    // フォーカスを戻す
    await nextTick();
    inputRef.value?.focus();

    setIsLoading(false);
  } catch (error: any) {
    setIsLoading(false);

    if (error.response?.status === 422) {
      showToast(error.response.data.errors.message[0]);
    }
  }
};

/** 初期化 */
onMounted(() => {
  props.chatClient.addMessage = (val: ChatMessage) => {
    messages.value.push(val);
  };

  props.chatClient.setUsers = (users: PusherUser[]) => {
    console.log('users', users);
    userList.value = [...users];
  };
});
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

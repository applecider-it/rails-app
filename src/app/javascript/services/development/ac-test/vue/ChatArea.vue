<script setup lang="ts">
import { ref, computed, onMounted } from 'vue';

import consumer from '@/channels/consumer';
import { showToast } from '@/services/ui/message';

import { sendApi } from '@/services/api/http';
import { getCurrentUser } from '@/services/application/application';
import { User } from '@/services/application/types';

/** チャットユーザー */
export type ChatUser = {
  id: number;
  name: string;
};

/** チャットメッセージ */
export type ChatMessage = {
  message: string;
  user: ChatUser;
};

const props = defineProps<{
  room: string;
}>();

const user = getCurrentUser() as User;

const message = ref<string>('');
const messages = ref<ChatMessage[]>([]);

const connectAc = () => {
  console.log('this.room', props.room);

  // ActionCable 接続
  consumer.subscriptions.create(
    { channel: 'ChatChannel', room: props.room },
    {
      received: (data: any) => onMessage(data),
    },
  );

  // WebSocketは、ページ遷移しても停止状態で保持されるので、明示的に切断処理をする
  window.addEventListener('pagehide', () => {
    consumer.disconnect();
  });
};

/** ActionCableメッセージ受信 */
const onMessage = (data: any) => {
  console.log('受信:', data);
  if (data.type === 'message') {
    messages.value.push(data.data as ChatMessage);
  } else if (data.type === 'subscribed') {
    if (data.data.id !== user.id) {
      const user = data.data as ChatUser;
      showToast(`${user.name}さんが、入室しました。`);
    }
  } else if (data.type === 'unsubscribed') {
    if (data.data.id !== user.id) {
      const user = data.data as ChatUser;
      showToast(`${user.name}さんが、退室しました。`);
    }
  }
};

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
  const data: any = { message: message.value, room: props.room };
  console.log(data);

  const url = '/development/ac_test_store';

  const response = await sendApi('POST', url, data);

  console.log('response.data', response.data);
  message.value = '';
};

onMounted(() => {
  connectAc();
});
</script>

<template>
  <div>
    <div>
      <input
        type="text"
        class="app-form-input"
        style="max-width: 30rem"
        v-model="message"
        placeholder="Message"
        @keydown="onKeydown"
      />

      <button @click="sendMessage" class="app-btn-primary w-auto ml-2 mt-2">
        Send
      </button>
    </div>

    <div class="h-72 my-5 overflow-y-scroll border-2">
      <ul>
        <li v-for="(msg, index) in reversedMessages" :key="index" class="p-1">
          {{ msg.message }}
          <span class="ml-3 text-sm text-gray-500">
            by {{ msg.user.name }} ({{ msg.user.id }})
          </span>
        </li>
      </ul>
    </div>
  </div>
</template>

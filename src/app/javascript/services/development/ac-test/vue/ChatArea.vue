<script setup lang="ts">
import { ref, computed, onMounted } from 'vue';

import consumer from '@/channels/consumer';
import { showToast } from '@/services/ui/message';

import { sendApi } from '@/services/api/http';
import { getCurrentUser } from '@/services/application/application';
import { CurrentUser } from '@/services/application/types';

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

const curretUser = getCurrentUser() as CurrentUser;

const message = ref<string>('');
const messages = ref<ChatMessage[]>([]);
const userList = ref<ChatUser[]>([]);

/** ActionCable接続 */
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
  if (data.type === 'message') {  // メッセージ
    messages.value.push(data.data as ChatMessage);
  } else if (data.type === 'subscribed') {  // 自分を含めて接続時
    const user = data.data as ChatUser;

    addUserIfNotExists(user);

    if (data.data.id !== curretUser.id) {
      showToast(`${user.name}さんが、入室しました。`);
      sendStay();
    }
  } else if (data.type === 'unsubscribed') {  // 自分を含めて接続時
    if (data.data.id !== curretUser.id) {
      const user = data.data as ChatUser;
      userList.value = userList.value.filter((u) => u.id !== user.id);

      showToast(`${user.name}さんが、退室しました。`);
    }
  } else if (data.type === 'stay') {  // 存在確認
    const user = data.data as ChatUser;
    addUserIfNotExists(user);
  }
};

/** 存在していない場合はユーザー追加 */
const addUserIfNotExists = (user: ChatUser) => {
  const exists = userList.value.some((u) => u.id === user.id);

  if (!exists) {
    console.log('push user', user);
    userList.value.push(user);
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

/** 滞在確認送信 */
const sendStay = async () => {
  const data: any = { room: props.room };
  console.log(data);

  const url = '/development/ac_test_stay';

  const response = await sendApi('POST', url, data);

  console.log('response.data', response.data);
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

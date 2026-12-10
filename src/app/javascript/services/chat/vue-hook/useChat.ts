import { ref, computed, nextTick } from 'vue';

import { showToast, setIsLoading } from '@/services/ui/message';

import { ChatMessage, PusherUser } from '../types';
import ChatClient from '../chat/ChatClient';

/**
 * チャット用
 */
export function useChat(room: string) {
  const message = ref<string>('');
  const messages = ref<ChatMessage[]>([]);
  const userList = ref<PusherUser[]>([]);
  const inputRef = ref<HTMLInputElement | null>(null);

  const chatClient = new ChatClient(
    room,
    (val: ChatMessage) => {
      messages.value.push(val);
    },
    (users: PusherUser[]) => {
      console.log('users', users);
      userList.value = [...users];
    },
  );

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
      await chatClient.sendMessage(message.value.trim());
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

  return {
    message,
    onKeydown,
    sendMessage,
    reversedMessages,
    userList,
    inputRef,
  };
}

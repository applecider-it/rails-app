import { ref, computed } from 'vue';

import { ChatMessage } from '../types';
import ChatClient from '../chat/ChatClient';
import { showToast } from '@/services/ui/message';

/**
 * チャット用
 */
export function useChat(room: string) {
  const message = ref<string>('');
  const messages = ref<ChatMessage[]>([]);

  const chatClient = new ChatClient(room, (val: ChatMessage) => {
    messages.value.push(val);
  });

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
    try {
      await chatClient.sendMessage(message.value.trim());
      message.value = '';
    } catch (error: any) {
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
  };
}

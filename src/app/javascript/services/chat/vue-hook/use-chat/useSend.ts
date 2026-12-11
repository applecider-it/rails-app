import { ref, computed, nextTick } from 'vue';
import type { Members, PresenceChannel } from 'pusher-js';

import { showToast, setIsLoading } from '@/services/ui/message';
import { pusher, delimiterString } from '@/services/api/pusher';
import { sendApi } from '@/services/api/http';

import { ChatMessage, PusherUserSending } from '../../types';

import { useUsers } from './useUsers';

/**
 * チャット用
 */
export function useSend(room: string) {
  const message = ref<string>('');
  const messages = ref<ChatMessage[]>([]);

  const inputRef = ref<HTMLInputElement | null>(null);

  /** Pusherに接続 */
  const connectPusher = (users: ReturnType<typeof useUsers>) => {
    const channelBaseId = 'presence-rails-chat-channel';
    const channelId = `${channelBaseId}${delimiterString}${room}`;

    // pusher 接続
    const channel = pusher.subscribe(channelId) as PresenceChannel;

    // WebSocketは、ページ遷移しても停止状態で保持されるので、明示的に切断処理をする
    window.addEventListener('pagehide', () => {
      pusher.disconnect();
    });

    channel.bind('new-message', (data: ChatMessage) => onMessage(data));

    // 接続時
    channel.bind('pusher:subscription_succeeded', (members: Members) => {
      users.subscriptionSucceeded(members);
    });

    // 他のユーザーの接続時
    channel.bind('pusher:member_added', (m: PusherUserSending) => {
      users.memberAdded(m);
    });

    // 他のユーザーの離脱時
    channel.bind('pusher:member_removed', (m: PusherUserSending) => {
      users.memberRemoved(m);
    });
  };

  /** Pusherメッセージ受信 */
  const onMessage = (data: ChatMessage) => {
    console.log('受信:', data);
    messages.value.push(data);
  };

  /** メッセージ送信 */
  const send = async (message: string) => {
    console.log('sendMessage', message);

    const data: any = { message, room: room };
    console.log(data);

    const url = '/chat/store';

    const response = await sendApi('POST', url, data);

    console.log('response.data', response.data);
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
    setIsLoading(true);
    try {
      await send(message.value.trim());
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
    inputRef,
    connectPusher,
  };
}

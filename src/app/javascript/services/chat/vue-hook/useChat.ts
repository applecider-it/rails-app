import { onMounted } from 'vue';

import { useUsers } from './use-chat/useUsers';
import { useSend } from './use-chat/useSend';

/**
 * チャット用
 */
export function useChat(room: string) {
  const users = useUsers();
  const send = useSend(room);

  onMounted(() => {
    send.connectPusher(users);
  });

  return {
    send,
    users,
  };
}

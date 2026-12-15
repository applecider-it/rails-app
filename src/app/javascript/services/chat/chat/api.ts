import { sendApi } from '@/services/api/http';

/** メッセージ送信 */
export const sendChatStore = async (room: string, message: string) => {
  const data: any = { message, room: room };

  const url = '/chat/store';

  const response = await sendApi('POST', url, data);

  traceLog('sendChatStore response.data', response.data);
};

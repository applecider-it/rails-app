import { sendApi } from '@/services/api/http';

/** メッセージ送信 */
export const sendChatStore = async (room: string, message: string) => {
  traceLog('sendMessage', message);

  const data: any = { message, room: room };
  traceLog(data);

  const url = '/chat/store';

  const response = await sendApi('POST', url, data);

  traceLog('response.data', response.data);
};

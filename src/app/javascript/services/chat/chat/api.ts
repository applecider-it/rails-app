import { sendApi } from '@/services/api/http';

/** メッセージ送信 */
export const sendChatStore = async (room: string, message: string) => {
  console.log('sendMessage', message);

  const data: any = { message, room: room };
  console.log(data);

  const url = '/chat/store';

  const response = await sendApi('POST', url, data);

  console.log('response.data', response.data);
};

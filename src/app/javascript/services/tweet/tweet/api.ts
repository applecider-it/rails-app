import { sendApi } from '@/services/api/http';

/** 新しいツイート送信 */
export async function sendTweet(content: string) {
  const data = { content };

  const response = await sendApi('POST', '/tweets', data);
  console.log('response.data', response.data);
  return response.data;
}

/** 一覧取得 */
export async function getList(page: number, keyword: string) {
  const response = await sendApi('GET', '/tweets/list', { page, keyword });

  return response.data;
}

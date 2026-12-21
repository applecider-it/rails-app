import { sendApi } from '@/services/api/http';

/** 新しいツイート送信 */
export async function sendTweet(content: string) {
  const data = { content };

  const response = await sendApi('POST', '/tweets', data);
  traceLog('sendTweet response.data', response.data);
}

/** 一覧取得 */
export async function getList(page: number, keyword: string) {
  const response = await sendApi('GET', '/tweets/list', { page, keyword });

  return response;
}

/** ツイート削除 */
export async function destroyTweet(id: number) {
  const response = await sendApi('DELETE', `/tweets/${id}`, {});
  traceLog('destroyTweet response.data', response.data);
}

/** ツイート更新 */
export async function updateTweet(id: number, content: string) {
  const data = { content };

  const response = await sendApi('PUT', `/tweets/${id}`, data);
  traceLog('updateTweet response.data', response.data);
}

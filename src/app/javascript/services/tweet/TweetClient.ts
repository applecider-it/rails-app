import { sendApi } from '@/services/api/http';

/**
 * ツイートクライアント
 */
export default class TweetClient {
  /** 一覧を最新の状態にする */
  public refreshList: Function;

  /**
   * 新しいツイート送信
   */
  async sendTweet(content: string) {
    const data: any = { content };

    const response = await sendApi('POST', '/js_tweets', data);
    console.log('response.data', response.data);
    return response.data;
  }

  /** 一覧取得 */
  async getList(page: number, keyword: string) {
    const response = await sendApi('GET', '/js_tweets/list', { page, keyword });

    return response.data;
  }
}

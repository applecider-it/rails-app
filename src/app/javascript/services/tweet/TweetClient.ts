import { sendApi } from '@/services/api/http';

export type RefreshListOptions = {
  scroll?: boolean;
  resetPage?: boolean;
};

/**
 * ツイートクライアント
 */
export default class TweetClient {
  /** 一覧を最新の状態にする */
  public refreshList:  (options?: RefreshListOptions) => Promise<void>;

  /**
   * 新しいツイート送信
   */
  public async sendTweet(content: string) {
    const data: any = { content };

    const response = await sendApi('POST', '/tweets', data);
    console.log('response.data', response.data);
    return response.data;
  }

  /** 一覧取得 */
  public async getList(page: number, keyword: string) {
    const response = await sendApi('GET', '/tweets/list', { page, keyword });

    return response.data;
  }
}

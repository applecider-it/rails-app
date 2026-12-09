import { useList } from './use-tweet/useList';
import { useNew } from './use-tweet/useNew';

import TweetClient from '../tweet/TweetClient';

/**
 * ツイート管理
 */
export function useTweet() {
  const tweetClient = new TweetClient();

  const list = useList(tweetClient);
  const newCtrl = useNew(tweetClient);

  return { list, newCtrl };
}

import { useList } from './use-tweet/useList';
import { useNew } from './use-tweet/useNew';

import { RefreshListOptions } from './use-tweet/useList';

/**
 * ツイート管理
 */
export function useTweet() {
  const list = useList();

  const newCtrl = useNew(async (options?: RefreshListOptions) => {
    list.refreshList(options);
  });

  return { list, newCtrl };
}

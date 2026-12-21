import { useList } from './use-tweet/useList';
import { useNew } from './use-tweet/useNew';
import { useDestroy } from './use-tweet/useDestroy';

import { RefreshListOptions } from './use-tweet/useList';

/**
 * ツイート管理
 */
export function useTweet() {
  const list = useList();

  const newCtrl = useNew(async (options?: RefreshListOptions) => {
    list.refreshList(options);
  });

  const destroy = useDestroy(async (options?: RefreshListOptions) => {
    list.refreshList(options);
  });

  return { list, newCtrl, destroy };
}

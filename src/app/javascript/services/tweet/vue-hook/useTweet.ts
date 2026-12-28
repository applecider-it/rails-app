import { useMain } from './use-tweet/useMain';
import { useList } from './use-tweet/useList';
import { useNew } from './use-tweet/useNew';
import { useDestroy } from './use-tweet/useDestroy';
import { useUpdate } from './use-tweet/useUpdate';

import { RefreshListOptions } from './use-tweet/useList';

/**
 * ツイート管理
 */
export function useTweet() {
  const main = useMain();

  const refreshList = async (options?: RefreshListOptions) => {
    list.refreshList(options);
  };

  const newCtrl = useNew(refreshList);

  const destroy = useDestroy(refreshList);

  const update = useUpdate(refreshList);

  const list = useList();

  return { list, newCtrl, destroy, update, main };
}

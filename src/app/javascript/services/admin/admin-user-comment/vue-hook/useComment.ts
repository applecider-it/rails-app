import { useMain } from './use-comment/useMain';
import { useList } from './use-comment/useList';
import { useNew } from './use-comment/useNew';
import { useDestroy } from './use-comment/useDestroy';
import { useUpdate } from './use-comment/useUpdate';

import { RefreshListOptions } from './use-comment/useList';

/**
 * ツイート管理
 */
export function useComment(target_id: string) {
  const main = useMain(target_id);

  const refreshList = async (options?: RefreshListOptions) => {
    list.refreshList(options);
  };

  const newCtrl = useNew(main, refreshList);

  const destroy = useDestroy(main, refreshList);

  const update = useUpdate(main, refreshList);

  const list = useList(main);

  return { list, newCtrl, destroy, update, main };
}

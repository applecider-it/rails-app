import { ref, onMounted, nextTick } from 'vue';

import { PaginationMeta } from '@/services/ui/types';

import { Comment } from '../../types';
import { getList } from '../../comment/api';

import type { useMain } from './useMain';

/** 一覧を最新にする処理用オプション */
export type RefreshListOptions = {
  /** trueの場合は、一覧の上にスクロール */
  scroll?: boolean;
  /** trueの場合は、pageを1にする */
  resetPage?: boolean;
};

/**
 * リスト管理
 */
export function useList(main: ReturnType<typeof useMain>) {
  const isInit = ref(false);
  const isLoading = ref(false);
  const comments = ref<Comment[]>([]);
  const page = ref(1);
  const paginationMeta = ref<PaginationMeta | null>(null);
  const scrollTargetRef = ref<HTMLElement | null>(null);

  /** 一覧を最新にする */
  const refreshList = async (
    options: RefreshListOptions = {},
  ): Promise<void> => {
    if (options.resetPage) page.value = 1;

    isLoading.value = true;
    const response = await getList(main.target_id, page.value);
    const data = response.data;
    isLoading.value = false;

    traceLog('refreshList', data);

    comments.value = data.comments;

    paginationMeta.value = data.pagination_meta;

    isInit.value = true;

    if (options.scroll) {
      await nextTick();
      scrollTargetRef.value?.scrollIntoView({
        behavior: 'smooth',
        block: 'start',
      });
    }
  };

  /** ページ変更 */
  const changePage = async (p: number) => {
    traceLog('changePage', p);

    page.value = p;

    await refreshList({ scroll: true });
  };

  onMounted(() => {
    refreshList();
  });

  return {
    isInit,
    refreshList,
    comments,
    paginationMeta,
    changePage,
    isLoading,
    scrollTargetRef,
  };
}

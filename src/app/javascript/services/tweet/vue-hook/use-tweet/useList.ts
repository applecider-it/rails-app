import { ref, onMounted, nextTick } from 'vue';

import { PaginationMeta } from '@/services/ui/types';

import { Tweet } from '../../types';
import { getList } from '../../tweet/api';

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
export function useList() {
  const isInit = ref(false);
  const isLoading = ref(false);
  const tweets = ref<Tweet[]>([]);
  const page = ref(1);
  const keyword = ref('');
  const paginationMeta = ref<PaginationMeta | null>(null);
  const scrollTargetRef = ref<HTMLElement | null>(null);

  /** 一覧を最新にする */
  const refreshList = async (
    options: RefreshListOptions = {},
  ): Promise<void> => {
    if (options.resetPage) page.value = 1;

    isLoading.value = true;
    const response = await getList(page.value, keyword.value);
    const data = response.data;
    isLoading.value = false;

    traceLog('refreshList', data);

    tweets.value = data.tweets;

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

  /** Enterキー */
  const onKeydown = (e: KeyboardEvent): void => {
    if (e.key === 'Enter') refreshList({ resetPage: true });
  };

  onMounted(() => {
    refreshList();
  });

  return {
    isInit,
    keyword,
    onKeydown,
    refreshList,
    tweets,
    paginationMeta,
    changePage,
    isLoading,
    scrollTargetRef,
  };
}

import { ref, onMounted, nextTick } from 'vue';

import { PaginationMeta } from '@/services/ui/types';

import { TweetContainer, Tweet } from '../../types';
import type TweetClient from '../../tweet/TweetClient';
import { RefreshListOptions } from '../../tweet/TweetClient';

export function useList(tweetClient: TweetClient) {
  const isInit = ref(false);
  const isLoading = ref(false);
  const tweetContainers = ref<TweetContainer[]>([]);
  const page = ref(1);
  const keyword = ref('');
  const paginationMeta = ref<PaginationMeta | null>(null);
  const target = ref(null);

  /** 一覧を最新にする */
  const refreshList = async (
    options: RefreshListOptions = {},
  ): Promise<void> => {
    if (options.resetPage) page.value = 1;

    isLoading.value = true;
    const data = await tweetClient.getList(page.value, keyword.value);
    isLoading.value = false;

    console.log('refreshList', data);

    const tweets: Tweet[] = data.tweets;

    const list: TweetContainer[] = tweets.map((tweet) => ({
      tweet,
    }));

    tweetContainers.value = list;

    paginationMeta.value = data.pagination_meta;

    isInit.value = true;

    if (options.scroll) {
      await nextTick();
      target.value?.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }
  };

  const changePage = async (p: number) => {
    console.log('changePage', p);

    page.value = p;

    await refreshList({ scroll: true });
  };

  /** Enterキー */
  const onKeydown = (e: KeyboardEvent): void => {
    if (e.key === 'Enter') refreshList({ resetPage: true });
  };

  onMounted(() => {
    tweetClient.refreshList = refreshList;
    tweetClient.refreshList();
  });

  return {
    isInit,
    keyword,
    onKeydown,
    refreshList,
    tweetContainers,
    paginationMeta,
    changePage,
    isLoading,
  };
}

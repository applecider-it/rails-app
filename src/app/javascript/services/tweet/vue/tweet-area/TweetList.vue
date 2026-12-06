<script setup lang="ts">
import { ref, onMounted, nextTick } from 'vue';

import LoadingInline from '@/services/ui/vue/message/LoadingInline.vue';
import Pagination from '@/services/ui/vue/nav/Pagination.vue';
import { stripTimezone, dateFormat } from '@/services/data/date';

import { PaginationMeta } from '@/services/ui/types';

import { TweetContainer, Tweet } from '../../types';
import type TweetClient from '../../TweetClient';
import { RefreshListOptions } from '../../TweetClient';

const props = defineProps<{
  tweetClient: TweetClient;
}>();

const isInit = ref(false);
const isLoading = ref(false);
const tweetContainers = ref<TweetContainer[]>([]);
const page = ref(1);
const keyword = ref('');
const paginationMeta = ref<PaginationMeta | null>(null);
const target = ref(null);

/** 一覧を最新にする */
const refreshList = async (options: RefreshListOptions = {}): Promise<void> => {
  if (options.resetPage) page.value = 1;

  isLoading.value = true;
  const data = await props.tweetClient.getList(page.value, keyword.value);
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
  props.tweetClient.refreshList = refreshList;
  props.tweetClient.refreshList();
});
</script>

<template>
  <div>
    <h3 class="app-h3 scroll-mt-2" ref="target">ツイート一覧</h3>

    <div v-if="isInit">
      <div>
        <input
          type="text"
          class="app-form-input w-auto"
          v-model="keyword"
          @keydown="onKeydown"
        />
        <button
          class="app-btn-primary ml-2"
          @click="refreshList({ resetPage: true })"
        >
          検索
        </button>
      </div>

      <div class="space-y-7 mt-7">
        <div
          v-for="tweetContainer in tweetContainers"
          :key="tweetContainer.tweet.id"
          class="border rounded-2xl p-6 border-emerald-200 shadow-lg"
        >
          <p class="text-gray-800 whitespace-pre-line">
            {{ tweetContainer.tweet.content }}
          </p>

          <p class="text-gray-500 text-sm mt-4 text-right">
            by {{ tweetContainer.tweet.user.name }} -
            {{
              dateFormat(
                new Date(stripTimezone(tweetContainer.tweet.created_at)),
                'full',
              )
            }}
          </p>
        </div>
      </div>

      <Pagination
        :paginationMeta="paginationMeta"
        @change-page="changePage"
        :isLoading="isLoading"
      />
    </div>

    <div v-else>
      <LoadingInline />
    </div>
  </div>
</template>

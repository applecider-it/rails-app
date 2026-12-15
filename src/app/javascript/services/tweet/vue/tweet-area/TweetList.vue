<script setup lang="ts">
import LoadingInline from '@/services/ui/vue/message/LoadingInline.vue';
import Pagination from '@/services/ui/vue/nav/Pagination.vue';
import { stripTimezone, dateFormat } from '@/services/data/date';

import { useTweet } from '../../vue-hook/useTweet.js';

const props = defineProps<{
  tweet: ReturnType<typeof useTweet>;
}>();

const {
  isInit,
  keyword,
  onKeydown,
  tweetContainers,
  refreshList,
  paginationMeta,
  changePage,
  isLoading,
} = props.tweet.list;

// ref用に展開
const { scrollTarget } = props.tweet.list;
</script>

<template>
  <div>
    <h3 class="app-h3 scroll-mt-2" ref="scrollTarget">ツイート一覧</h3>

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
        v-if="paginationMeta"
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

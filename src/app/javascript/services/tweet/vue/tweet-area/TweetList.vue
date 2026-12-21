<script setup lang="ts">
import LoadingInline from '@/services/ui/vue/message/LoadingInline.vue';
import Pagination from '@/services/ui/vue/nav/Pagination.vue';
import { stripTimezone, dateFormat } from '@/services/data/date';
import { getCurrentUser } from '@/services/application/application';
import { User } from '@/services/application/types';

import { useTweet } from '../../vue-hook/useTweet.js';

const props = defineProps<{
  tweet: ReturnType<typeof useTweet>;
}>();

const currentUser = getCurrentUser() as User;

const {
  isInit,
  keyword,
  onKeydown,
  refreshList,
  tweetContainers,
  paginationMeta,
  changePage,
  isLoading,
  scrollTarget,
} = props.tweet.list;

const { onDestroy } = props.tweet.destroy;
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
          <div class="text-gray-800 whitespace-pre-line">
            {{ tweetContainer.tweet.content }}
          </div>

          <div class="text-gray-500 text-sm mt-4 text-right">
            by {{ tweetContainer.tweet.user.name }} -
            {{
              dateFormat(
                new Date(stripTimezone(tweetContainer.tweet.created_at)),
                'full',
              )
            }}
          </div>

          <div v-if="currentUser.id === tweetContainer.tweet.user.id" class="mt-4 text-right">
            <button
              class="app-btn-danger"
              @click="onDestroy(tweetContainer.tweet.id)"
            >
              削除
            </button>
          </div>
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

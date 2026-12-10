<script setup lang="ts">
import { computed } from 'vue';

import LoadingInline from '@/services/ui/vue/message/LoadingInline.vue';
import Pagination from '@/services/ui/vue/nav/Pagination.vue';
import { stripTimezone, dateFormat } from '@/services/data/date';

import { useTweet } from '../../vue-hook/useTweet.js';

const props = defineProps<{
  tweet: ReturnType<typeof useTweet>;
}>();

const list = computed(() => {
  return props.tweet.list;
});

// ref用に展開
const { scrollTarget } = props.tweet.list;
</script>

<template>
  <div>
    <h3 class="app-h3 scroll-mt-2" ref="scrollTarget">ツイート一覧</h3>

    <div v-if="list.isInit.value">
      <div>
        <input
          type="text"
          class="app-form-input w-auto"
          v-model="list.keyword.value"
          @keydown="list.onKeydown"
        />
        <button
          class="app-btn-primary ml-2"
          @click="list.refreshList({ resetPage: true })"
        >
          検索
        </button>
      </div>

      <div class="space-y-7 mt-7">
        <div
          v-for="tweetContainer in list.tweetContainers.value"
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
        v-if="list.paginationMeta.value"
        :paginationMeta="list.paginationMeta.value"
        @change-page="list.changePage"
        :isLoading="list.isLoading.value"
      />
    </div>

    <div v-else>
      <LoadingInline />
    </div>
  </div>
</template>

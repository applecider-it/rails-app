<script setup lang="ts">
import LoadingInline from '@/services/ui/vue/message/LoadingInline.vue';
import Pagination from '@/services/ui/vue/nav/Pagination.vue';

import ListArea from './tweet-list/ListArea.vue';

import { useTweet } from '../../vue-hook/useTweet.js';

const props = defineProps<{
  tweetCtrl: ReturnType<typeof useTweet>;
}>();

const {
  isInit,
  keyword,
  onKeydown,
  refreshList,
  tweetContainers,
  paginationMeta,
  changePage,
  isLoading,
  scrollTargetRef,
} = props.tweetCtrl.list;
</script>

<template>
  <div>
    <h3 class="app-h3 scroll-mt-2" ref="scrollTargetRef">ツイート一覧</h3>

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

      <ListArea :tweetCtrl="tweetCtrl" :tweetContainers="tweetContainers" />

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

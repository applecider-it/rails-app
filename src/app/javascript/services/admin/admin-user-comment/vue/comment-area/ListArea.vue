<script setup lang="ts">
import LoadingInline from '@/services/ui/vue/message/LoadingInline.vue';
import Pagination from '@/services/ui/vue/nav/Pagination.vue';

import List from './list-area/List.vue';

import { useComment } from '../../vue-hook/useComment.js';

const props = defineProps<{
  commentCtrl: ReturnType<typeof useComment>;
}>();

const {
  isInit,
  comments,
  paginationMeta,
  changePage,
  isLoading,
  scrollTargetRef,
} = props.commentCtrl.list;
</script>

<template>
  <div>
    <h3 class="app-admin-h3 scroll-mt-2" ref="scrollTargetRef">コメント一覧</h3>

    <div v-if="isInit">
      <List :commentCtrl="commentCtrl" :comments="comments" />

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

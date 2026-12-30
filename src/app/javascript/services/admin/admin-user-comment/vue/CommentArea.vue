<script setup lang="ts">
import NewArea from './comment-area/NewArea.vue';
import ListArea from './comment-area/ListArea.vue';

import { useComment } from '../vue-hook/useComment.js';

const props = defineProps<{ target_id: string }>();

const commentCtrl = useComment(props.target_id);
</script>

<template>
  <div class="border-2 border-gray-300 p-3 rounded text-sm shadow-lg">
    <h3 class="app-admin-h3">管理者コメント</h3>

    <NewArea :commentCtrl="commentCtrl" />

    <ListArea :commentCtrl="commentCtrl" class="mt-10" />
  </div>
</template>

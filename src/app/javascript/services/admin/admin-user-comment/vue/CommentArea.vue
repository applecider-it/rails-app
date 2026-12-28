<script setup lang="ts">
import NewArea from './comment-area/NewArea.vue';
import ListArea from './comment-area/ListArea.vue';

import { useComment } from '../vue-hook/useComment.js';

const props = defineProps<{ target_id: string }>();

const commentCtrl = useComment(props.target_id);
</script>

<template>
  <div>
    <h2 class="app-admin-h2">管理者コメント</h2>

    <NewArea :commentCtrl="commentCtrl" />

    <ListArea :commentCtrl="commentCtrl" class="mt-10" />
  </div>
</template>

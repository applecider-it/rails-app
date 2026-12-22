<script setup lang="ts">
import NewArea from './tweet-area/NewArea.vue';
import ListArea from './tweet-area/ListArea.vue';

import { useTweet } from '../vue-hook/useTweet.js';

const props = defineProps<{}>();

const tweetCtrl = useTweet();
</script>

<template>
  <div>
    <h2 class="app-h2">ツイート</h2>

    <NewArea :tweetCtrl="tweetCtrl" />

    <ListArea :tweetCtrl="tweetCtrl" class="mt-10" />
  </div>
</template>

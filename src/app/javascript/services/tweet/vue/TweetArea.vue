<script setup lang="ts">
import TweetNew from './tweet-area/TweetNew.vue';
import TweetList from './tweet-area/TweetList.vue';

import { useTweet } from '../vue-hook/useTweet.js';

const props = defineProps<{}>();

const tweetCtrl = useTweet();
</script>

<template>
  <div>
    <h2 class="app-h2">ツイート</h2>

    <TweetNew :tweetCtrl="tweetCtrl" />

    <TweetList :tweetCtrl="tweetCtrl" class="mt-10" />
  </div>
</template>

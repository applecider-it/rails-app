<script setup lang="ts">
import TweetNew from './tweet-area/TweetNew.vue';
import TweetList from './tweet-area/TweetList.vue';

import { useTweet } from '../vue-hook/useTweet.js';

const props = defineProps<{
}>();

const tweet = useTweet();
</script>

<template>
  <div>
    <h2 class="app-h2">ツイート</h2>

    <TweetNew :tweet="tweet" />

    <TweetList :tweet="tweet" class="mt-10" />
  </div>
</template>

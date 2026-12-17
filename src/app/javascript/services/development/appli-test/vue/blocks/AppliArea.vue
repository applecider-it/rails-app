<script setup lang="ts">
/** UI動作確認 */

import { useAppli } from '@/services/appli/vue-hook/useAppli';

const { isActive } = useAppli((flg) => {
  console.log('アプリフラグが変更されました。', flg);
});
</script>

<template>
  <div>
    <h3 class="app-h3">アプリ動作確認(Vue)</h3>

    <div class="my-10 p-10 border-4">
      <div v-if="isActive">アプリで起動</div>
      <div v-else>ブラウザで起動</div>
    </div>

    <div class="my-10 p-5 border">
      <div>
        <a href="https://www.google.com/" class="app-link-normal"
          >外部サイトリンク</a
        >
      </div>
      <div>
        <a href="https://www.google.com/" class="app-link-normal"
          ><span>外部サイトリンク(Span付き)</span></a
        >
      </div>
      <div>
        <a
          href="https://www.google.com/"
          class="app-link-normal"
          target="_blank"
          >外部サイトリンク(target付き)</a
        >
      </div>
      <div>
        <a href="javascript:console.log(123)" class="app-link-normal"
          >javascriptリンク</a
        >
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
/** UI動作確認 */

import { showToast, setIsLoading } from '@/services/ui/message';

/** ロード画面の動作確認 */
const loadingTest = () => {
  console.log('Loading');
  setIsLoading(true);
  setTimeout(() => {
    setIsLoading(false);
  }, 2000);
};
</script>

<template>
  <div>
    <h3 class="app-h3">UI動作確認</h3>

    <div class="mt-5">
      <div class="space-x-3">
        <button class="app-btn-secondary" @click="loadingTest">Loading</button>
      </div>
    </div>

    <div class="mt-5 flex flex-wrap gap-x-4 gap-y-2">
      <button class="app-btn-primary" @click="showToast('トーストテスト')">
        Toast
      </button>
    </div>

    <div class="mt-5 h-250 bg-gray-300">
      スクロールテスト用スペース
    </div>
  </div>
</template>

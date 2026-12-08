<script setup lang="ts">
/** ファイルモーダル動作確認 */

import { onMounted } from 'vue';

import { openFile } from '@/services/file-modal/file';

/** ファイルモーダルの動作確認 */
const fileModalTest = async () => {
  console.log('fileModalTest');
  const url = await openFile('');
  console.log('fileModalTest result', { url });
};

onMounted(() => {
  fileModalTest();
});
</script>

<template>
  <div>
    <h3 class="app-h3">ファイルモーダル動作確認</h3>

    <div class="mt-5">
      <div class="space-x-3">
        <button class="app-btn-secondary" @click="fileModalTest">
          fileModalTest
        </button>
      </div>
    </div>
  </div>
</template>

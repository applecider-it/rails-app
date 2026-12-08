<script setup lang="ts">
/** ファイルモーダル動作確認 */

import { onMounted, ref } from 'vue';

import { openFile } from '@/services/file-modal/file-modal';

const result = ref<any>(null);

/** ファイルモーダルの動作確認 */
const fileModalTest = async () => {
  console.log('fileModalTest');
  const url = await openFile();
  console.log('fileModalTest result', { url });

  result.value = url;
};

const trace = (val: any) => {
  return JSON.stringify(val);
};

onMounted(() => {
  //fileModalTest();
});
</script>

<template>
  <div>
    <h3 class="app-h3">ファイルモーダル動作確認</h3>

    <div class="mt-5">
      <div>
        <button class="app-btn-secondary" @click="fileModalTest">
          fileModalTest
        </button>
      </div>
      <div class="border p-2 mt-3">result: {{ trace(result) }}</div>
    </div>
  </div>
</template>

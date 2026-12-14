<script setup lang="ts">
/** Job動作確認 */

import { ref } from 'vue';

import { showToast, setIsLoading } from '@/services/ui/message';
import { sendApi } from '@/services/api/http';

const startJob = async () => {
  await sendStart();
};

/** 開始送信 */
const sendStart = async () => {
  const data: any = {};
  console.log(data);

  const url = '/development/job_test_start';

  const response = await sendApi('POST', url, data);

  console.log('response.data', response.data);
};
</script>

<template>
  <div>
    <h3 class="app-h3">Job動作確認</h3>

    <div class="mt-5 flex flex-wrap gap-x-4 gap-y-2">
      <button class="app-btn-primary" @click="startJob">Start</button>
    </div>
  </div>
</template>

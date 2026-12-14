<script setup lang="ts">
/** Job動作確認 */

import { ref, onMounted } from 'vue';

import { showToast, setIsLoading } from '@/services/ui/message';
import { sendApi } from '@/services/api/http';

const enable = ref(false);
const percent = ref(0);

/** 開始 */
const startJob = async () => {
  if (!enable.value) {
    showToast('ジョブが実行中です。', 'alert');
    return;
  }

  enable.value = false;
  percent.value = 0;

  setIsLoading(true);
  await sendStart();
  setIsLoading(false);

  showToast('開始しました。');

  next();
};

/** 状態確認 */
const checkJob = async () => {
  console.log('checkJob');
  const response = await sendCheck();
  const result = response.data;

  console.log('result', result);

  percent.value = result.percent;
  enable.value = result.start;

  if (!result.start) {
    next();
  } else {
    if (percent.value == 100) showToast('完了しました。');
  }
};

/** 次のチェックの予約 */
const next = async () => {
  setTimeout(() => {
    checkJob();
  }, 1000 * 4);
};

/** 開始送信 */
const sendStart = async () => {
  const data: any = {};
  console.log(data);

  const url = '/development/job_test_start';

  const response = await sendApi('POST', url, data);

  console.log('response.data', response.data);
};

/** 状態確認送信 */
const sendCheck = async () => {
  const data: any = {};
  console.log(data);

  const url = '/development/job_test_check';

  const response = await sendApi('POST', url, data);

  return response;
};

onMounted(() => {
  checkJob();
});
</script>

<template>
  <div>
    <h3 class="app-h3">Job動作確認</h3>

    <div class="mt-5 flex flex-wrap gap-x-4 gap-y-2 items-center">
      <button
        :class="enable ? `app-btn-primary` : `app-btn-white`"
        @click="startJob"
      >
        Start
      </button>
      <div>percent: {{ percent }}</div>
    </div>
  </div>
</template>

<script setup lang="ts">
/** Job動作確認 */

import { ref, onMounted } from 'vue';

import { showToast, setIsLoading } from '@/services/ui/message';
import { sendApi } from '@/services/api/http';

const enable = ref(false);
const message = ref('');

/** 開始 */
const startJob = async () => {
  if (!enable.value) return;

  enable.value = false;
  message.value = '........';

  setIsLoading(true);
  const response = await sendStart();
  const result = response.data;
  setIsLoading(false);

  if (result.status) {
    showToast('開始しました。');
  } else {
    showToast('開始できません。', 'alert');
  }

  next();
};

/** 状態確認 */
const checkJob = async () => {
  console.log('checkJob');
  const response = await sendCheck();
  const result = response.data;

  console.log('result', result);

  enable.value = result.can_begin;

  if (result.type == 'process') {
    message.value = `進捗: ${result.info.cursor} / ${result.info.total}`;
  } else if (result.type == 'end') {
    message.value = '';
  }

  if (!enable.value) {
    next();
  } else {
    if (result.type == 'end') showToast('完了しました。');
  }
};

/** ジョブ削除 */
const deleteJob = async () => {
  if (enable.value) return;

  setIsLoading(true);
  await sendDelete();
  setIsLoading(false);

  showToast('削除しました。');

  checkJob();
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

  return response;
};

/** 状態確認送信 */
const sendCheck = async () => {
  const data: any = {};
  console.log(data);

  const url = '/development/job_test_check';

  const response = await sendApi('POST', url, data);

  return response;
};

/** 削除送信 */
const sendDelete = async () => {
  const data: any = {};
  console.log(data);

  const url = '/development/job_test_delete';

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

    <div class="space-x-2">
      <button
        :class="enable ? `app-btn-primary` : `app-btn-white`"
        @click="startJob"
      >
        Start
      </button>
      <span>{{ message }}</span>
    </div>

    <div class="mt-5 space-x-2">
      <span
        >ジョブが落ちて操作不能になったときは状態管理をクリアする必要がある。
        実際に利用する場合は、管理画面などに配置する。</span
      >

      <button
        :class="!enable ? `app-btn-danger` : `app-btn-white`"
        @click="deleteJob"
      >
        状態管理をクリア
      </button>
    </div>
  </div>
</template>

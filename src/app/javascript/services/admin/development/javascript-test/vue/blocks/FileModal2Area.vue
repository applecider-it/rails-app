<script setup lang="ts">
/** モーダルウィンドウ経由のファイルモーダル動作確認 */

import { onMounted, ref } from 'vue';

import { openFile } from '@/services/file-modal/file-modal';

import Modal from '@/services/ui/vue/popup/Modal.vue';
import { useModal } from '@/services/ui/vue-hook/useModal';

const result = ref<any>(null);

// Composable の呼び出し
const modal = useModal<string>();

/** モーダルウィンドウを開いて結果を待機する */
const handleOpenModal = async () => {
  // openModal を呼ぶと Promise を返し、閉じるまでここで処理が一時停止します
  const val = await modal.open('');

  if (val !== null) {
    console.log('モーダルで確定された値:', val);
  } else {
    console.log('モーダルがキャンセルされました');
  }

  result.value = val;
};

/** ファイルモーダルの動作確認 */
const fileModalTest = async () => {
  console.log('fileModalTest');
  const rec = await openFile();
  console.log('fileModalTest result', { rec });

  modal.value.value = JSON.stringify(rec);
};

const trace = (val: any) => {
  return JSON.stringify(val);
};

onMounted(() => {});
</script>

<template>
  <div>
    <h3 class="app-h3">モーダルウィンドウ経由のファイルモーダル動作確認</h3>

    <div class="mt-5 space-y-2">
      <div class="space-x-2">
        <button class="app-btn-primary" @click="handleOpenModal">
          モーダルウィンドウ
        </button>
      </div>
      <div class="border p-2 mt-3">result: {{ trace(result) }}</div>
    </div>
  </div>

  <Modal :isOpen="modal.isOpen.value" :onClose="modal.onCancel">
    <h2 class="text-xl font-bold mb-2">モーダルタイトル</h2>

    <div>
      <button class="app-btn-secondary" @click="fileModalTest">
        fileModalTest
      </button>
    </div>

    <div class="my-4">
      <input type="text" class="app-form-input" v-model="modal.value.value" />
    </div>

    <button @click="modal.onCommit" class="app-btn-primary mr-2" type="button">
      決定
    </button>

    <button @click="modal.onCancel" class="app-btn-secondary" type="button">
      キャンセル
    </button>
  </Modal>
</template>

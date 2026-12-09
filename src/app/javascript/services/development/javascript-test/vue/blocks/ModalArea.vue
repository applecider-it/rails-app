<script setup lang="ts">
/** モーダルウィンドウ動作確認 */
import { ref } from 'vue';

import { showToast, setIsLoading } from '@/services/ui/message';

import Modal from '@/services/ui/vue/popup/Modal.vue';
import { useModal } from '@/services/ui/vue-hook/useModal';

// Composable の呼び出し
const modal = useModal<string>();

const initialValue = ref('');

const result = ref('');

/** モーダルウィンドウを開いて結果を待機する */
const handleOpenModal = async () => {
  // openModal を呼ぶと Promise を返し、閉じるまでここで処理が一時停止します
  const val = await modal.open(initialValue.value);

  if (val !== null) {
    console.log('モーダルで確定された値:', val);
  } else {
    console.log('モーダルがキャンセルされました');
  }

  result.value = val;
};

/** ロード画面の動作確認 */
const loadingTest = () => {
  console.log('Loading');
  setIsLoading(true);
  setTimeout(() => {
    setIsLoading(false);
  }, 2000);
};

const trace = (val: any) => {
  return JSON.stringify(val);
};
</script>

<template>
  <div>
    <h3 class="app-h3">モーダルウィンドウ動作確認</h3>

    <div class="mt-5 space-y-2">
      <div class="space-x-2">
        <button class="app-btn-primary" @click="handleOpenModal">
          モーダルウィンドウ
        </button>
      </div>
      <div>
        initialValue:
        <input type="text" class="app-form-input" v-model="initialValue" />
      </div>
      <div>modal.value.value (作業用変数): {{ trace(modal.value.value) }}</div>
      <div>result: {{ trace(result) }}</div>
    </div>
  </div>

  <Modal :isOpen="modal.isOpen.value" :onClose="modal.onCancel">
    <h2 class="text-xl font-bold mb-2">モーダルタイトル</h2>

    <div class="my-4">
      <textarea
        rows="3"
        cols="40"
        class="w-full border rounded-sm p-2"
        placeholder="What's happening?"
        v-model="modal.value.value"
      />
    </div>

    <div class="my-5 space-x-3">
      <button class="app-btn-secondary" @click="loadingTest">Loading</button>

      <button
        class="app-btn-secondary"
        @click="showToast('トーストテスト')"
      >
        Toast
      </button>
    </div>

    <button @click="modal.onCommit" class="app-btn-primary mr-2" type="button">
      決定
    </button>

    <button @click="modal.onCancel" class="app-btn-secondary" type="button">
      キャンセル
    </button>
  </Modal>
</template>

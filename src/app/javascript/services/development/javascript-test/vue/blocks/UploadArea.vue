<script setup lang="ts">
/** アップロード動作確認 */

import { ref, onMounted } from 'vue';

import { showToast, setIsLoading } from '@/services/ui/message';
import { sendApi } from '@/services/api/http';

import { setupFileDragAndDrop } from '@/services/form/drag-and-drop';

const fileInput = ref<HTMLInputElement | null>(null);
const dropZone = ref<HTMLElement | null>(null);
const fileInfo = ref<HTMLElement | null>(null);
const selectedFile = ref<File | null>(null);

const handleFileChange = (event: Event) => {
  const input = event.target as HTMLInputElement;
  selectedFile.value = input.files?.[0] ?? null;
};

const upload = async () => {
  if (!selectedFile.value) return;

  const formData = new FormData();
  formData.append('attachment', selectedFile.value);

  setIsLoading(true);

  const result = await sendApi('POST', '/development/upload_test', formData, {
    multipart: true,
  });

  console.log('result', result);
  console.log('result.data', result.data);

  setIsLoading(false);

  showToast('アップロード完了');

  // ファイル入力をクリア
  selectedFile.value = null;
  if (fileInput.value) fileInput.value.value = null;
  if (fileInfo.value) fileInfo.value.textContent = null;
};

onMounted(() => {
  if (!dropZone.value || !fileInput.value || !fileInfo.value) return;

  // コールバック内ではnull絞り込みが効かないので、ローカル変数に取り出す
  const info = fileInfo.value;
  const dragoverClass = 'bg-gray-300';

  setupFileDragAndDrop(
    dropZone.value,
    fileInput.value,
    (text) => (info.textContent = text),
    dragoverClass,
  );
});
</script>

<template>
  <div>
    <h3 class="app-h3">アップロード動作確認</h3>

    <div class="mt-5">
      <div
        ref="dropZone"
        class="border-2 border-dashed bg-gray-100 border-gray-400 p-6 rounded-lg text-gray-400 cursor-pointer"
      >
        ここにファイルをドラッグ＆ドロップしてください
      </div>
      <div ref="fileInfo"></div>

      <div class="mt-3">
        <input
          type="file"
          ref="fileInput"
          @change="handleFileChange"
          class="app-form-input w-auto"
        />
        <button class="app-btn-secondary ml-2" @click="upload">
          アップロード
        </button>
      </div>
    </div>
  </div>
</template>

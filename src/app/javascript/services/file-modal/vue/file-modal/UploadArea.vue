<script setup lang="ts">
import { computed } from 'vue';

import type { useFileModal } from '../../vue-hook/useFileModal';

interface Props {
  fileModal: ReturnType<typeof useFileModal>;
}

const props = defineProps<Props>();

const upload = computed(() => props.fileModal.upload);

// ref用に展開
const { dropZone, fileInput, fileInfo } = props.fileModal.upload;
</script>

<template>
  <h3 class="font-bold">アップロード</h3>

  <div class="mt-1">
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
        @change="upload.handleFileChange"
        class="app-form-input w-auto"
      />
      <button class="app-btn-primary ml-2" @click="upload.uploadFile">
        アップロード
      </button>
    </div>
  </div>
</template>

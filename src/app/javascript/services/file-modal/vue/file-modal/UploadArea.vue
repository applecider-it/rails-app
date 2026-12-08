<script setup lang="ts">
import type { useFileModal } from '../../vue-hook/useFileModal';

interface Props {
  fileModal: ReturnType<typeof useFileModal>;
}

const props = defineProps<Props>();

// ref用に展開
const { dropZone, fileInput, fileInfo } = props.fileModal;
</script>

<template>
  <div>
    <h3 class="font-bold my-2">アップロード</h3>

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
          @change="fileModal.handleFileChange"
          class="app-form-input w-auto"
        />
        <button class="app-btn-primary ml-2" @click="fileModal.upload">
          アップロード
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import Modal from '@/services/ui/vue/popup/Modal.vue';
import type { useFileModal } from '../vue-hook/useFileModal';

import ListArea from './file-modal/ListArea.vue';
import InputArea from './file-modal/InputArea.vue';
import UploadArea from './file-modal/UploadArea.vue';

interface Props {
  fileModal: ReturnType<typeof useFileModal>;
}

const props = defineProps<Props>();
</script>

<template>
  <Modal
    :isOpen="fileModal.modal.isOpen.value"
    :onClose="fileModal.modal.onCancel"
    zIndexClass="z-80"
  >
    <h2 class="text-xl font-bold mb-2">ファイル</h2>

    <div class="border-y py-2">
      <ListArea :fileModal="fileModal" />
    </div>
    <div class="border-b py-2">
      <InputArea :fileModal="fileModal" />
    </div>
    <div class="border-b py-2">
      <UploadArea :fileModal="fileModal" />
    </div>

    <button
      @click="fileModal.modal.onCancel"
      class="app-btn-secondary mt-4"
      type="button"
    >
      キャンセル
    </button>
  </Modal>
</template>

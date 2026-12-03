<script setup lang="ts">
import Modal from '@/services/ui/vue/popup/Modal.vue';
import type { useFileModal } from '../vue-hook/useFileModal';

interface Props {
  fileModal: ReturnType<typeof useFileModal>;
}

const props = defineProps<Props>();
</script>

<template>
  <Modal
    :isOpen="fileModal.modal.isOpen.value"
    :onClose="fileModal.modal.onCancel"
  >
    <h2 class="text-xl font-bold mb-2">画像</h2>

    <h3 class="font-bold my-2">一覧から選択</h3>

    <div class="min-h-20">
      <div v-if="!fileModal.loading.value">
        <div v-if="fileModal.pageCount.value > 0">
          <div>
            {{ fileModal.page.value }} / {{ fileModal.pageCount.value }}

            <span
              v-if="fileModal.hasPrev()"
              class="app-link-normal ml-4"
              @click="fileModal.prev"
            >
              前のページ
            </span>

            <span
              v-if="fileModal.hasNext()"
              class="app-link-normal ml-4"
              @click="fileModal.next"
            >
              次のページ
            </span>
          </div>
          <div class="flex flex-wrap gap-1 items-center mt-2">
            <img
              v-for="(src, index) in fileModal.images.value"
              :key="index"
              :src="src"
              class="w-10 object-cover"
              @click="fileModal.onSelectImage(src)"
            />
          </div>
        </div>
        <div v-else>画像がありません。</div>
      </div>
    </div>

    <h3 class="font-bold my-2">URL指定</h3>

    <div class="my-4 flex flex-wrap gap-1 items-center">
      <div>URL:</div>
      <input
        type="text"
        class="app-form-input w-auto"
        v-model="fileModal.modal.value.value"
      />

      <button
        @click="fileModal.modal.onCommit"
        class="app-btn-primary mr-2"
        type="button"
      >
        決定
      </button>
    </div>

    <button
      @click="fileModal.modal.onCancel"
      class="app-btn-secondary"
      type="button"
    >
      キャンセル
    </button>
  </Modal>
</template>

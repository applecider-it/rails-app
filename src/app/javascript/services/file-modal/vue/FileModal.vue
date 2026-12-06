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
    :zIndexClass="`z-80`"
  >
    <h2 class="text-xl font-bold mb-2">ファイル</h2>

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
            <template
              v-for="(file, index) in fileModal.files.value"
              :key="index"
            >
              <img
                v-if="file.is_image"
                :src="file.file_url"
                :title="file.title"
                class="max-w-10 max-h-10 object-cover border cursor-pointer"
                @click="fileModal.onSelectFile(file)"
              />
              <span
                v-else
                :title="file.title"
                class="flex h-10 w-10 cursor-pointer items-center justify-center overflow-hidden border px-0.2 text-center text-[9px] leading-tight break-all text-gray-600"
                @click="fileModal.onSelectFile(file)"
              >
                <span class="line-clamp-3">{{ file.title }}</span>
              </span>
            </template>
          </div>
        </div>
        <div v-else>ファイルがありません。</div>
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

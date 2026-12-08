<script setup lang="ts">
import type { useFileModal } from '../../vue-hook/useFileModal';

interface Props {
  fileModal: ReturnType<typeof useFileModal>;
}

const props = defineProps<Props>();
</script>

<template>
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
            v-else
            class="ml-4 text-gray-300"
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
          <span
            v-else
            class="ml-4 text-gray-300"
          >
            次のページ
          </span>
        </div>
        <div class="flex flex-wrap gap-1 items-center mt-2">
          <template v-for="(file, index) in fileModal.files.value" :key="index">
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
</template>

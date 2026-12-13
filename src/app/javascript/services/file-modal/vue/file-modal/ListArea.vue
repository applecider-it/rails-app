<script setup lang="ts">
import { isLoading } from '@/services/ui/message';
import Pagination from '@/services/ui/vue/nav/Pagination.vue';

import type { useFileModal } from '../../vue-hook/useFileModal';

interface Props {
  fileModal: ReturnType<typeof useFileModal>;
}

const props = defineProps<Props>();

const { paginationMeta, files, onSelectFile, changePage } =
  props.fileModal.list;
</script>

<template>
  <h3 class="font-bold">一覧から選択</h3>

  <div class="min-h-20">
    <div v-if="paginationMeta">
      <div v-if="paginationMeta.total_count > 0">
        <div class="flex flex-wrap gap-1 items-center my-2">
          <template v-for="(file, index) in files" :key="index">
            <img
              v-if="file.attached.is_image"
              :src="file.attached.file_url"
              :title="file.title"
              class="size-11 object-cover border cursor-pointer"
              @click="onSelectFile(file)"
            />
            <span
              v-else
              :title="file.title"
              class="flex size-11 cursor-pointer items-center justify-center overflow-hidden border px-0.2 text-center text-[9px] leading-tight break-all text-gray-600"
              @click="onSelectFile(file)"
            >
              <span class="line-clamp-3">{{ file.title }}</span>
            </span>
          </template>
        </div>
        <Pagination
          :paginationMeta="paginationMeta"
          @change-page="changePage"
          :isLoading="isLoading()"
          :isPopup="true"
        />
      </div>
      <div v-else>ファイルがありません。</div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { PaginationMeta } from '../../types';

const props = defineProps<{
  paginationMeta: PaginationMeta;
  isLoading: boolean;
}>();

const emit = defineEmits<{
  (e: 'change-page', page: number): void;
}>();

const changePage = (p: number) => {
  if (props.isLoading) return;

  console.log('changePage', p);

  emit('change-page', p);
};

const btnClass = () => {
  return [
    'border p-2 rounded text-white transition-colors duration-300 ease-in-out cursor-pointer',
    props.isLoading ? 'bg-gray-300' : 'bg-gray-500',
  ];
};
</script>

<template>
  <div class="flex items-center justify-between py-4">
    <span>
      <button
        v-if="paginationMeta.prev_page"
        @click="changePage(paginationMeta.prev_page)"
        :class="btnClass()"
      >
        前のページ
      </button>
    </span>
    <span>
      {{ paginationMeta.current_page }} / {{ paginationMeta.total_pages }} (
      {{ paginationMeta.total_count }} )
    </span>
    <span>
      <button
        v-if="paginationMeta.next_page"
        @click="changePage(paginationMeta.next_page)"
        :class="btnClass()"
      >
        次のページ
      </button>
    </span>
  </div>
</template>

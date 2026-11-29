<script setup lang="ts">
type PaginationMeta = {
  current_page: number;
  next_page: number;
  prev_page: number;
  total_pages: number;
  total_count: number;
  per_page: number;
};

defineProps<{
  paginationMeta: PaginationMeta;
}>();

const emit = defineEmits<{
  (e: 'change-page', page: number): void;
}>();
</script>

<template>
  <div class="flex items-center justify-between py-4">
    <span>
      <button
        v-if="paginationMeta.prev_page"
        @click="emit('change-page', paginationMeta.prev_page)"
        class="app-btn-secondary"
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
        @click="emit('change-page', paginationMeta.next_page)"
        class="app-btn-secondary"
      >
        次のページ
      </button>
    </span>
  </div>
</template>

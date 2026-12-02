<script setup lang="ts">
import { computed } from 'vue';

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

const cssClasses = {
  link: {
    btnBase:
      'rounded-full px-5 py-3 text-sm font-medium text-white transition cursor-pointer',
    span: 'rounded-full border border-slate-300 bg-white px-5 py-3 text-sm font-medium text-slate-700 transition hover:bg-slate-50',
  },
};

const btnClass = computed(() => {
  return [
    cssClasses.link.btnBase,
    props.isLoading ? 'bg-gray-300' : 'bg-indigo-600 hover:bg-indigo-500',
  ];
});
</script>

<template>
  <div class="flex items-center justify-between py-10">
    <span>
      <button
        v-if="paginationMeta.prev_page"
        @click="changePage(paginationMeta.prev_page)"
        :class="btnClass"
      >
        前のページ
      </button>
      <span v-else :class="cssClasses.link.span"> 前のページ </span>
    </span>

    <span class="text-sm text-slate-500">
      <span class="font-semibold text-slate-900"
        >{{ paginationMeta.current_page }}
      </span>
      / {{ paginationMeta.total_pages }}
    </span>

    <span>
      <button
        v-if="paginationMeta.next_page"
        @click="changePage(paginationMeta.next_page)"
        :class="btnClass"
      >
        次のページ
      </button>
      <span v-else :class="cssClasses.link.span"> 次のページ </span>
    </span>
  </div>
</template>

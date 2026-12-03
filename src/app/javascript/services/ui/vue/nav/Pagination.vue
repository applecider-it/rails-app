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
  // プライマリー（md以上）
  primary: {
    btnBase:
      'rounded-full px-5 py-2 text-sm font-medium text-white transition cursor-pointer',
    span: 'rounded-full border border-slate-300 bg-white px-5 py-2 text-sm font-medium text-slate-700 transition hover:bg-slate-50',
    pageBtnBase:
      'rounded-full px-2 py-1 text-sm font-medium text-white transition cursor-pointer',
    pageSpan:
      'rounded-full border border-slate-300 bg-white px-2 py-1 text-sm font-medium text-slate-700 transition hover:bg-slate-50',
  },
  // レスポンシブ（md未満）
  responsive: {
    btnBase:
      'rounded-full px-5 py-3 text-sm font-medium text-white transition cursor-pointer',
    span: 'rounded-full border border-slate-300 bg-white px-5 py-3 text-sm font-medium text-slate-700 transition hover:bg-slate-50',
  },
};

const stateClass = computed(() =>
  props.isLoading
    ? 'bg-gray-300 cursor-not-allowed'
    : 'bg-indigo-600 hover:bg-indigo-500',
);

const primaryBtnClass = computed(() => [
  cssClasses.primary.btnBase,
  stateClass.value,
]);
const primaryPageBtnClass = computed(() => [
  cssClasses.primary.pageBtnBase,
  stateClass.value,
]);
const responsiveBtnClass = computed(() => [
  cssClasses.responsive.btnBase,
  stateClass.value,
]);

// Kaminariの paginator.render に合わせて、2ページ以上のときだけ表示
const isVisible = computed(
  () =>
    props.paginationMeta.total_pages > 1 &&
    !props.paginationMeta.is_out_of_range,
);
</script>

<template>
  <template v-if="isVisible">
    <!-- プライマリーページネーション -->
    <nav
      class="my-10 hidden justify-between space-x-2 md:flex items-center"
      role="navigation"
      aria-label="pager"
    >
      <span class="space-x-1">
        <span>
          <span
            v-if="paginationMeta.is_first_page"
            :class="cssClasses.primary.span"
          >
            最初
          </span>
          <button
            v-else
            :disabled="isLoading"
            :class="primaryBtnClass"
            @click="changePage(1)"
          >
            最初
          </button>
        </span>
        <span>
          <span
            v-if="paginationMeta.is_first_page"
            :class="cssClasses.primary.span"
          >
            前へ
          </span>
          <button
            v-else
            :disabled="isLoading"
            :class="primaryBtnClass"
            @click="changePage(paginationMeta.prev_page)"
          >
            前へ
          </button>
        </span>
      </span>

      <span class="space-x-1">
        <template
          v-for="(item, index) in paginationMeta.pages"
          :key="item.type === 'page' ? `page-${item.page}` : `gap-${index}`"
        >
          <span v-if="item.type === 'page'">
            <span v-if="item.current" :class="cssClasses.primary.pageSpan">
              {{ item.page }}
            </span>
            <button
              v-else
              :disabled="isLoading"
              :class="primaryPageBtnClass"
              @click="changePage(item.page)"
            >
              {{ item.page }}
            </button>
          </span>
          <span v-else class="px-2">&hellip;</span>
        </template>
      </span>

      <span class="space-x-1">
        <span>
          <span
            v-if="paginationMeta.is_last_page"
            :class="cssClasses.primary.span"
          >
            次へ
          </span>
          <button
            v-else
            :disabled="isLoading"
            :class="primaryBtnClass"
            @click="changePage(paginationMeta.next_page)"
          >
            次へ
          </button>
        </span>
        <span>
          <span
            v-if="paginationMeta.is_last_page"
            :class="cssClasses.primary.span"
          >
            最後
          </span>
          <button
            v-else
            :disabled="isLoading"
            :class="primaryBtnClass"
            @click="changePage(paginationMeta.total_pages)"
          >
            最後
          </button>
        </span>
      </span>
    </nav>

    <!-- レスポンシブページネーション -->
    <nav
      class="my-10 flex justify-between md:hidden items-center"
      role="navigation"
      aria-label="pager"
    >
      <span>
        <span
          v-if="paginationMeta.is_first_page"
          :class="cssClasses.responsive.span"
        >
          前のページ
        </span>
        <button
          v-else
          :disabled="isLoading"
          :class="responsiveBtnClass"
          @click="changePage(paginationMeta.prev_page)"
        >
          前のページ
        </button>
      </span>

      <span class="text-sm text-slate-500">
        <span class="font-semibold text-slate-900">
          {{ paginationMeta.current_page }}
        </span>
        / {{ paginationMeta.total_pages }}
      </span>

      <span>
        <span
          v-if="paginationMeta.is_last_page"
          :class="cssClasses.responsive.span"
        >
          次のページ
        </span>
        <button
          v-else
          :disabled="isLoading"
          :class="responsiveBtnClass"
          @click="changePage(paginationMeta.next_page)"
        >
          次のページ
        </button>
      </span>
    </nav>
  </template>
</template>

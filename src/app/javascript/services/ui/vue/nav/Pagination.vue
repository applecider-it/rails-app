<script setup lang="ts">
import { computed } from 'vue';

import { PaginationMeta } from '../../types';

const props = defineProps<{
  paginationMeta: PaginationMeta;
  isLoading: boolean;
  isPopup?: boolean;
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
  primary: {
    btn: {
      btnBase:
        'rounded-full px-5 py-2 text-sm font-medium text-white transition cursor-pointer',
      span: 'rounded-full border border-slate-300 bg-white px-5 py-2 text-sm font-medium text-slate-700 transition hover:bg-slate-50',
    },
    pageBtn: {
      btnBase:
        'rounded-full px-2 py-1 text-sm font-medium text-white transition cursor-pointer',
      span: 'rounded-full border border-slate-300 bg-white px-2 py-1 text-sm font-medium text-slate-700 transition hover:bg-slate-50',
    },
  },
  responsive: {
    btn: {
      btnBase:
        'rounded-full px-5 py-3 text-sm font-medium text-white transition cursor-pointer',
      span: 'rounded-full border border-slate-300 bg-white px-5 py-3 text-sm font-medium text-slate-700 transition hover:bg-slate-50',
    },
  },
};

const stateClass = computed(() =>
  props.isLoading ? 'bg-gray-300' : 'bg-indigo-600 hover:bg-indigo-500',
);

const btnClassPrimaryBtn = computed(() => [
  cssClasses.primary.btn.btnBase,
  stateClass.value,
]);
const btnClassPrimaryPageBtn = computed(() => [
  cssClasses.primary.pageBtn.btnBase,
  stateClass.value,
]);
const btnClassResponsiveBtn = computed(() => [
  cssClasses.responsive.btn.btnBase,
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
      class="hidden justify-between space-x-2 md:flex items-center"
      :class="[isPopup ? `my-0` : `my-10`]"
      role="navigation"
      aria-label="pager"
    >
      <span class="space-x-1">
        <span>
          <span
            v-if="paginationMeta.is_first_page"
            :class="cssClasses.primary.btn.span"
          >
            最初
          </span>
          <button v-else :class="btnClassPrimaryBtn" @click="changePage(1)">
            最初
          </button>
        </span>
        <span>
          <span
            v-if="paginationMeta.is_first_page"
            :class="cssClasses.primary.btn.span"
          >
            前へ
          </span>
          <button
            v-else
            :class="btnClassPrimaryBtn"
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
            <span v-if="item.current" :class="cssClasses.primary.pageBtn.span">
              {{ item.page }}
            </span>
            <button
              v-else
              :class="btnClassPrimaryPageBtn"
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
            :class="cssClasses.primary.btn.span"
          >
            次へ
          </span>
          <button
            v-else
            :class="btnClassPrimaryBtn"
            @click="changePage(paginationMeta.next_page)"
          >
            次へ
          </button>
        </span>
        <span>
          <span
            v-if="paginationMeta.is_last_page"
            :class="cssClasses.primary.btn.span"
          >
            最後
          </span>
          <button
            v-else
            :class="btnClassPrimaryBtn"
            @click="changePage(paginationMeta.total_pages)"
          >
            最後
          </button>
        </span>
      </span>
    </nav>

    <!-- レスポンシブページネーション -->
    <nav
      class="flex justify-between md:hidden items-center"
      :class="[isPopup ? `my-0` : `my-10`]"
      role="navigation"
      aria-label="pager"
    >
      <span>
        <span
          v-if="paginationMeta.is_first_page"
          :class="cssClasses.responsive.btn.span"
        >
          前のページ
        </span>
        <button
          v-else
          :class="btnClassResponsiveBtn"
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
          :class="cssClasses.responsive.btn.span"
        >
          次のページ
        </span>
        <button
          v-else
          :class="btnClassResponsiveBtn"
          @click="changePage(paginationMeta.next_page)"
        >
          次のページ
        </button>
      </span>
    </nav>
  </template>
</template>

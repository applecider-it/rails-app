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

const isVisible = computed(() => props.paginationMeta.pages > 1);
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
          <button
            v-if="paginationMeta.previous"
            :class="btnClassPrimaryBtn"
            @click="changePage(1)"
          >
            最初
          </button>
          <span v-else :class="cssClasses.primary.btn.span"> 最初 </span>
        </span>
        <span>
          <button
            v-if="paginationMeta.previous"
            :class="btnClassPrimaryBtn"
            @click="changePage(paginationMeta.previous)"
          >
            前へ
          </button>
          <span v-else :class="cssClasses.primary.btn.span"> 前へ </span>
        </span>
      </span>

      <span class="space-x-1">
        <template v-for="(item, index) in paginationMeta.series" :key="index">
          <span v-if="item.type === 'gap'" class="px-2">&hellip;</span>
          <span v-else>
            <span
              v-if="item.type === 'current'"
              :class="cssClasses.primary.pageBtn.span"
            >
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
        </template>
      </span>

      <span class="space-x-1">
        <span>
          <button
            v-if="paginationMeta.next"
            :class="btnClassPrimaryBtn"
            @click="changePage(paginationMeta.next)"
          >
            次へ
          </button>
          <span v-else :class="cssClasses.primary.btn.span"> 次へ </span>
        </span>
        <span>
          <button
            v-if="paginationMeta.next"
            :class="btnClassPrimaryBtn"
            @click="changePage(paginationMeta.pages)"
          >
            最後
          </button>
          <span v-else :class="cssClasses.primary.btn.span"> 最後 </span>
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
        <button
          v-if="paginationMeta.previous"
          :class="btnClassResponsiveBtn"
          @click="changePage(paginationMeta.previous)"
        >
          前のページ
        </button>
        <span v-else :class="cssClasses.responsive.btn.span"> 前のページ </span>
      </span>

      <span class="text-sm text-slate-500">
        <span class="font-semibold text-slate-900">
          {{ paginationMeta.page }}
        </span>
        / {{ paginationMeta.pages }}
      </span>

      <span>
        <button
          v-if="paginationMeta.next"
          :class="btnClassResponsiveBtn"
          @click="changePage(paginationMeta.next)"
        >
          次のページ
        </button>
        <span v-else :class="cssClasses.responsive.btn.span"> 次のページ </span>
      </span>
    </nav>
  </template>
</template>

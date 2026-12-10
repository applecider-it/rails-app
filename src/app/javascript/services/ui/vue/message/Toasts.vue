<script setup lang="ts">
import type { Toasts, Toast } from '../../types';
import { useToast } from '../../vue-hook/useToast';

defineProps<{
  toast: ReturnType<typeof useToast>;
}>();

function computedClass(toast: Toast) {
  let colors = ['bg-blue-200', 'border-cyan-900'];

  const otherColors: Record<string, string[]> = {
    alert: ['bg-red-200', 'border-amber-800'],
  };

  const other = otherColors[toast.type];
  if (other) colors = other;

  return [
    'relative', // これがないと、.toast-leave-active適用時にposition: absoluteの影響で消えるトーストが前面になることがある
    'w-max', // これがないと、.toast-leave-active適用時にposition: absoluteの影響で潰れてしまう
    'max-w-[calc(100vw-3rem)]',
    'whitespace-pre-line',
    'break-words', // アスキー文字の改行で必要
    'text-sm',
    'border-2',
    'text-black',
    'px-3',
    'py-1',
    'rounded-lg',
    'shadow-lg',
    ...colors,
  ];
}
</script>

<template>
  <TransitionGroup
    name="toast"
    tag="div"
    class="fixed right-4 z-90 flex flex-col items-end gap-3"
    :style="{ top: toast.topPx.value + 'px' }"
  >
    <div
      v-for="toast in toast.toasts.value"
      :key="toast.id"
      :class="computedClass(toast)"
    >
      {{ toast.message }}
    </div>
  </TransitionGroup>
</template>

<style scoped>
/* 登場: 右からスライドイン */
.toast-enter-active {
  transition: all 0.5s ease-out;
}
.toast-enter-from {
  transform: translateX(100px);
  opacity: 0;
}

/* 退場: 右へスライドアウト */
.toast-leave-active {
  transition: all 0.5s ease-in;
  /* toast-moveを機能させるために必要 */
  position: absolute;
}
.toast-leave-to {
  transform: translateX(100px);
  opacity: 0;
}

/* 他のトーストが上に詰まるときの動き */
.toast-move {
  transition: transform 0.3s ease;
}
</style>

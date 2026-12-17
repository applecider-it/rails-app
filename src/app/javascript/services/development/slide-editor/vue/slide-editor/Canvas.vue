<script setup lang="ts">
import { SlideElement, InteractionType } from '../../types';

interface Props {
  elements: SlideElement[];
  selectedId: string | null;
  /** グリッドの1マスのサイズ(px) */
  gridSize?: number;
  /** グリッド線を表示するか */
  showGrid?: boolean;
}

withDefaults(defineProps<Props>(), {
  gridSize: 10,
  showGrid: true,
});

const emit = defineEmits<{
  deselect: [];
  startInteraction: [e: PointerEvent, type: InteractionType, el: SlideElement];
}>();
</script>

<template>
  <main class="flex-1 p-6 overflow-auto flex bg-slate-200">
    <div
      class="relative w-200 h-112.5 bg-white shadow-xl rounded-sm overflow-hidden m-auto shrink-0"
      @pointerdown="emit('deselect')"
    >
      <!-- グリッド線（要素より背面、クリックは透過、1マス分の小さな画像を作って、それをタイル状に敷き詰めている） -->
      <div
        v-if="showGrid"
        class="absolute inset-0 pointer-events-none"
        :style="{
          backgroundImage: `
            linear-gradient(to right, rgba(0, 0, 0, 0.06) 1px, transparent 1px),
            linear-gradient(to bottom, rgba(0, 0, 0, 0.06) 1px, transparent 1px)
          `,
          backgroundSize: `${gridSize}px ${gridSize}px`,
        }"
      ></div>

      <!-- スライド要素リスト（配列の後の要素ほど手前に表示されます） -->
      <div
        v-for="(el, index) in elements"
        :key="el.id"
        class="absolute cursor-move flex items-center justify-center border border-transparent box-border"
        :class="{
          'ring-2 ring-blue-500 ring-offset-1': el.id === selectedId,
        }"
        :style="{
          left: `${el.x}px`,
          top: `${el.y}px`,
          width: `${el.width}px`,
          height: `${el.height}px`,
          backgroundColor: el.type === 'shape' ? el.color : 'transparent',
          color: el.type === 'text' ? el.color : '#ffffff',
        }"
        @pointerdown="emit('startInteraction', $event, 'drag', el)"
      >
        <!-- テキスト・図形コンテンツ -->
        <div
          class="w-full h-full flex items-center justify-center wrap-break-word px-2 font-medium"
          :style="{ fontSize: `${el.fontSize}px` }"
        >
          {{ el.content }}
        </div>

        <!-- リサイズハンドル -->
        <div
          v-if="el.id === selectedId"
          class="absolute -right-1.5 -bottom-1.5 w-3.5 h-3.5 bg-blue-600 border-2 border-white rounded-full cursor-se-resize shadow-sm"
          @pointerdown="emit('startInteraction', $event, 'resize', el)"
        ></div>
      </div>
    </div>
  </main>
</template>

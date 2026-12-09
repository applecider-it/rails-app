<script setup lang="ts">
import ClearIcon from '@/services/ui/vue/icon/ClearIcon.vue';

import { useRichtextEditor } from '../../../vue-hook/useRichtextEditor';
import { toolbarCommon } from '../../../richtext-editor/toolbar';

interface Props {
  richtextEditor: ReturnType<typeof useRichtextEditor>;
}

const props = defineProps<Props>();

/** 文字色ボタンに表示する色の選択肢（label: ツールチップ用、value: カラーコード） */
const COLORS = [
  { label: '赤', value: '#dc2626' },
  { label: '青', value: '#2563eb' },
  { label: '緑', value: '#16a34a' },
];
</script>

<template>
  <div class="flex items-center gap-px">
    <button
      v-for="c in COLORS"
      :key="c.value"
      @click="
        richtextEditor.editor.value.chain().focus().setColor(c.value).run()
      "
      :title="c.label"
      class="w-6 h-6 rounded-full border border-gray-300"
      :style="{ backgroundColor: c.value }"
      type="button"
    ></button>

    <input
      type="color"
      class="w-8 h-8 p-0 border border-gray-300 rounded-sm cursor-pointer"
      :value="
        richtextEditor.editor.value.getAttributes('textStyle').color ||
        '#000000'
      "
      @input="
        richtextEditor.editor.value
          .chain()
          .focus()
          .setColor(($event.target as HTMLInputElement).value)
          .run()
      "
    />

    <button
      @click="richtextEditor.editor.value.chain().focus().unsetColor().run()"
      :class="[toolbarCommon.classes.btn, toolbarCommon.classes.btnUnactive]"
      type="button"
      title="色リセット"
    >
      <div class="flex items-center">
        <span>色</span>
        <ClearIcon class="size-4" />
      </div>
    </button>
  </div>
</template>

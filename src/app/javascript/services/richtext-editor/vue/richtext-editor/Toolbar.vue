<script setup lang="ts">
import ListIcon from '@/services/ui/vue/icon/ListIcon.vue';
import NumIcon from '@/services/ui/vue/icon/NumIcon.vue';
import FileIcon from '@/services/ui/vue/icon/FileIcon.vue';
import ColumnsIcon from '@/services/ui/vue/icon/ColumnsIcon.vue';

import { useRichtextEditor } from '../../vue-hook/useRichtextEditor';

import {
  currentBlock,
  changeBlock,
  BLOCK_OPTIONS,
} from '../../richtext-editor/parts/headings';
import { addFileToEditor } from '../../richtext-editor/parts/file';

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

/** ツールバーボタン共通のクラス */
const btnClass =
  'px-3 py-1.5 text-sm font-medium rounded-sm border transition-colors cursor-pointer';

/** ボタンが有効状態のときのクラス */
const btnActiveClass = 'bg-blue-600 text-white border-blue-600';

/** ボタンが無効状態（未適用）のときのクラス */
const btnUnactiveClass =
  'bg-white text-gray-700 border-gray-300 hover:bg-gray-100';
</script>

<template>
  <div
    class="flex justify-between items-center px-4 py-2 bg-gray-50 border-b border-gray-200"
  >
    <div
      v-if="!richtextEditor.isCodeView.value && richtextEditor.editor.value"
      class="flex gap-2 flex-wrap"
    >
      <select
        :value="currentBlock(richtextEditor.editor)"
        @change="
          changeBlock(
            richtextEditor.editor,
            ($event.target as HTMLSelectElement).value,
          )
        "
        class="text-sm border border-gray-300 rounded-sm bg-white text-gray-700"
      >
        <option v-for="o in BLOCK_OPTIONS" :key="o.value" :value="o.value">
          {{ o.label }}
        </option>
      </select>

      <button
        @click="richtextEditor.editor.value.chain().focus().toggleBold().run()"
        :class="[
          btnClass,
          richtextEditor.editor.value.isActive('bold')
            ? btnActiveClass
            : btnUnactiveClass,
        ]"
        type="button"
      >
        B
      </button>

      <button
        @click="
          richtextEditor.editor.value.chain().focus().toggleItalic().run()
        "
        :class="[
          btnClass,
          richtextEditor.editor.value.isActive('italic')
            ? btnActiveClass
            : btnUnactiveClass,
        ]"
        type="button"
      >
        I
      </button>

      <button
        @click="
          richtextEditor.editor.value.chain().focus().insertColumns().run()
        "
        :class="[
          btnClass,
          richtextEditor.editor.value.isActive('columns')
            ? btnActiveClass
            : btnUnactiveClass,
        ]"
        type="button"
      >
        <ColumnsIcon class="size-4" />
      </button>

      <button
        @click="
          richtextEditor.editor.value.chain().focus().toggleBulletList().run()
        "
        :class="[
          btnClass,
          richtextEditor.editor.value.isActive('bulletList')
            ? btnActiveClass
            : btnUnactiveClass,
        ]"
        type="button"
      >
        <ListIcon class="size-4" />
      </button>

      <button
        @click="
          richtextEditor.editor.value.chain().focus().toggleOrderedList().run()
        "
        :class="[
          btnClass,
          richtextEditor.editor.value.isActive('orderedList')
            ? btnActiveClass
            : btnUnactiveClass,
        ]"
        type="button"
      >
        <NumIcon class="size-4" />
      </button>

      <button
        @click="addFileToEditor(richtextEditor.editor)"
        :class="[btnClass, btnUnactiveClass]"
        type="button"
      >
        <FileIcon class="size-4" />
      </button>

      <div class="flex items-center gap-1">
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
          @click="
            richtextEditor.editor.value.chain().focus().unsetColor().run()
          "
          :class="[btnClass, btnUnactiveClass]"
          type="button"
        >
          色リセット
        </button>
      </div>

      <button
        @click="
          richtextEditor.editor.value
            .chain()
            .focus()
            .unsetAllMarks()
            .clearNodes()
            .run()
        "
        :class="[btnClass, btnUnactiveClass]"
        type="button"
      >
        書式クリア
      </button>
    </div>

    <button
      @click="richtextEditor.toggleView()"
      class="px-3 py-1.5 text-sm font-medium bg-gray-200 text-gray-700 rounded-sm hover:bg-gray-300 transition-colors ml-auto"
      type="button"
    >
      {{ richtextEditor.isCodeView.value ? 'エディターに戻る' : 'HTMLを表示' }}
    </button>
  </div>
</template>

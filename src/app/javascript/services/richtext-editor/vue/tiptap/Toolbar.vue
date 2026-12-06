<script setup lang="ts">
import ListIcon from '@/services/ui/vue/icon/ListIcon.vue';
import NumIcon from '@/services/ui/vue/icon/NumIcon.vue';
import FileIcon from '@/services/ui/vue/icon/FileIcon.vue';
import ColumnsIcon from '@/services/ui/vue/icon/ColumnsIcon.vue';

import { COLORS, BLOCK_OPTIONS } from '../../richtext-editor/parts';

import { useRichtextEditor } from '../../vue-hook/useRichtextEditor';

interface Props {
  richtextEditor: ReturnType<typeof useRichtextEditor>;
}

const props = defineProps<Props>();

const editor = props.richtextEditor.editor;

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
      v-if="!richtextEditor.isCodeView.value && editor"
      class="flex gap-2 flex-wrap"
    >
      <select
        :value="richtextEditor.currentBlock()"
        @change="
          richtextEditor.changeBlock(($event.target as HTMLSelectElement).value)
        "
        class="text-sm border border-gray-300 rounded-sm bg-white text-gray-700"
      >
        <option v-for="o in BLOCK_OPTIONS" :key="o.value" :value="o.value">
          {{ o.label }}
        </option>
      </select>

      <button
        @click="editor.chain().focus().toggleBold().run()"
        :class="[
          btnClass,
          editor.isActive('bold') ? btnActiveClass : btnUnactiveClass,
        ]"
        type="button"
      >
        B
      </button>

      <button
        @click="editor.chain().focus().toggleItalic().run()"
        :class="[
          btnClass,
          editor.isActive('italic') ? btnActiveClass : btnUnactiveClass,
        ]"
        type="button"
      >
        I
      </button>

      <button
        @click="editor.chain().focus().insertColumns().run()"
        :class="[
          btnClass,
          editor.isActive('columns') ? btnActiveClass : btnUnactiveClass,
        ]"
        type="button"
      >
        <ColumnsIcon class="size-4" />
      </button>

      <button
        @click="editor.chain().focus().toggleBulletList().run()"
        :class="[
          btnClass,
          editor.isActive('bulletList') ? btnActiveClass : btnUnactiveClass,
        ]"
        type="button"
      >
        <ListIcon class="size-4" />
      </button>

      <button
        @click="editor.chain().focus().toggleOrderedList().run()"
        :class="[
          btnClass,
          editor.isActive('orderedList') ? btnActiveClass : btnUnactiveClass,
        ]"
        type="button"
      >
        <NumIcon class="size-4" />
      </button>

      <button
        @click="richtextEditor.addFile()"
        :class="[btnClass, btnUnactiveClass]"
        type="button"
      >
        <FileIcon class="size-4" />
      </button>

      <div class="flex items-center gap-1">
        <button
          v-for="c in COLORS"
          :key="c.value"
          @click="editor.chain().focus().setColor(c.value).run()"
          :title="c.label"
          class="w-6 h-6 rounded-full border border-gray-300"
          :style="{ backgroundColor: c.value }"
          type="button"
        ></button>

        <input
          type="color"
          class="w-8 h-8 p-0 border border-gray-300 rounded-sm cursor-pointer"
          :value="editor.getAttributes('textStyle').color || '#000000'"
          @input="
            editor
              .chain()
              .focus()
              .setColor(($event.target as HTMLInputElement).value)
              .run()
          "
        />

        <button
          @click="editor.chain().focus().unsetColor().run()"
          :class="[btnClass, btnUnactiveClass]"
          type="button"
        >
          色リセット
        </button>
      </div>

      <button
        @click="editor.chain().focus().unsetAllMarks().clearNodes().run()"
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

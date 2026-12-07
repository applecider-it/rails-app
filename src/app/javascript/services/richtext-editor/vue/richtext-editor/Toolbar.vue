<script setup lang="ts">
import FileIcon from '@/services/ui/vue/icon/FileIcon.vue';
import ColumnsIcon from '@/services/ui/vue/icon/ColumnsIcon.vue';

import { useRichtextEditor } from '../../vue-hook/useRichtextEditor';

import {
  btnClass,
  btnActiveClass,
  btnUnactiveClass,
} from '../../richtext-editor/toolbar';

import Align from './toolbar/Align.vue';
import Color from './toolbar/Color.vue';
import List from './toolbar/List.vue';
import Style from './toolbar/Style.vue';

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

      <Style :richtextEditor="richtextEditor" />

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
        title="分割"
      >
        <ColumnsIcon class="size-4" />
      </button>

      <Align :richtextEditor="richtextEditor" />

      <List :richtextEditor="richtextEditor" />

      <button
        @click="addFileToEditor(richtextEditor.editor)"
        :class="[btnClass, btnUnactiveClass]"
        type="button"
        title="ファイル"
      >
        <FileIcon class="size-4" />
      </button>

      <Color :richtextEditor="richtextEditor" />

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

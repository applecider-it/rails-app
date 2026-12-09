<script setup lang="ts">
import { useRichtextEditor } from '../../vue-hook/useRichtextEditor';

import AlignButton from './toolbar/AlignButton.vue';
import ColorButton from './toolbar/ColorButton.vue';
import ListButton from './toolbar/ListButton.vue';
import StyleButton from './toolbar/StyleButton.vue';
import ColumnsButton from './toolbar/ColumnsButton.vue';
import HeadingsButton from './toolbar/HeadingsButton.vue';
import FileButton from './toolbar/FileButton.vue';
import ClearButton from './toolbar/ClearButton.vue';
import TableButton from './toolbar/TableButton.vue';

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
      <HeadingsButton :richtextEditor="richtextEditor" />

      <StyleButton :richtextEditor="richtextEditor" />

      <ColumnsButton :richtextEditor="richtextEditor" />

      <AlignButton :richtextEditor="richtextEditor" />

      <ListButton :richtextEditor="richtextEditor" />

      <TableButton :richtextEditor="richtextEditor" />

      <FileButton :richtextEditor="richtextEditor" />

      <ColorButton :richtextEditor="richtextEditor" />

      <ClearButton :richtextEditor="richtextEditor" />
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

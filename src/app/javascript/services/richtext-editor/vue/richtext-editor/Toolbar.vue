<script setup lang="ts">
import { useRichtextEditor } from '../../vue-hook/useRichtextEditor';

import Align from './toolbar/Align.vue';
import Color from './toolbar/Color.vue';
import List from './toolbar/List.vue';
import Style from './toolbar/Style.vue';
import Columns from './toolbar/Columns.vue';
import Headings from './toolbar/Headings.vue';
import File from './toolbar/File.vue';
import Clear from './toolbar/Clear.vue';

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
      <Headings :richtextEditor="richtextEditor" />

      <Style :richtextEditor="richtextEditor" />

      <Columns :richtextEditor="richtextEditor" />

      <Align :richtextEditor="richtextEditor" />

      <List :richtextEditor="richtextEditor" />

      <File :richtextEditor="richtextEditor" />

      <Color :richtextEditor="richtextEditor" />

      <Clear :richtextEditor="richtextEditor" />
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

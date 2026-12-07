<script setup lang="ts">
import { useRichtextEditor } from '../../../vue-hook/useRichtextEditor';
import {
  currentBlock,
  changeBlock,
  BLOCK_OPTIONS,
} from '../../../richtext-editor/parts/headings';

interface Props {
  richtextEditor: ReturnType<typeof useRichtextEditor>;
}

const props = defineProps<Props>();
</script>

<template>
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
</template>

<script setup lang="ts">
import { useRichtextEditor } from '../../../vue-hook/useRichtextEditor';
import {
  btnClass,
  btnUnactiveClass,
} from '../../../richtext-editor/toolbar';

interface Props {
  richtextEditor: ReturnType<typeof useRichtextEditor>;
}

const props = defineProps<Props>();
</script>

<template>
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
</template>

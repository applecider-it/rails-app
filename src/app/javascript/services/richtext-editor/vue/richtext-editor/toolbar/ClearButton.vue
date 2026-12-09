<script setup lang="ts">
import { useRichtextEditor } from '../../../vue-hook/useRichtextEditor';
import { toolbarCommon } from '../../../richtext-editor/toolbar';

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
    :class="[toolbarCommon.classes.btn, toolbarCommon.classes.btnUnactive]"
    type="button"
  >
    書式クリア
  </button>
</template>

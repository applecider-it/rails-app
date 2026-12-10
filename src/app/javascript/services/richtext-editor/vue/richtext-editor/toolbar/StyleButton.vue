<script setup lang="ts">
import { computed } from 'vue';

import { useRichtextEditor } from '../../../vue-hook/useRichtextEditor';
import { toolbarCommon } from '../../../richtext-editor/toolbar';

interface Props {
  richtextEditor: ReturnType<typeof useRichtextEditor>;
}

const props = defineProps<Props>();

const editor = computed(() => {
  return props.richtextEditor.editor.value;
});
</script>

<template>
  <div class="flex gap-px">
    <button
      @click="editor?.chain().focus().toggleBold().run()"
      :class="[
        toolbarCommon.classes.btn,
        editor?.isActive('bold')
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="太字"
    >
      <div class="w-2">B</div>
    </button>

    <button
      @click="editor?.chain().focus().toggleItalic().run()"
      :class="[
        toolbarCommon.classes.btn,
        editor?.isActive('italic')
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="斜体"
    >
      <div class="w-2">I</div>
    </button>
  </div>
</template>

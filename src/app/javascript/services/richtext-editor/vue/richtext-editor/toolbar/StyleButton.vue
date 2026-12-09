<script setup lang="ts">
import { useRichtextEditor } from '../../../vue-hook/useRichtextEditor';
import { toolbarCommon } from '../../../richtext-editor/toolbar';

interface Props {
  richtextEditor: ReturnType<typeof useRichtextEditor>;
}

const props = defineProps<Props>();
</script>

<template>
  <div class="flex gap-px">
    <button
      @click="richtextEditor.editor.value.chain().focus().toggleBold().run()"
      :class="[
        toolbarCommon.classes.btn,
        richtextEditor.editor.value.isActive('bold')
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="太字"
    >
      <div class="w-2">B</div>
    </button>

    <button
      @click="richtextEditor.editor.value.chain().focus().toggleItalic().run()"
      :class="[
        toolbarCommon.classes.btn,
        richtextEditor.editor.value.isActive('italic')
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

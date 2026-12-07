<script setup lang="ts">
import { useRichtextEditor } from '../../../vue-hook/useRichtextEditor';
import {
  btnClass,
  btnActiveClass,
  btnUnactiveClass,
} from '../../../richtext-editor/toolbar';

interface Props {
  richtextEditor: ReturnType<typeof useRichtextEditor>;
}

const props = defineProps<Props>();
</script>

<template>
  <div>
    <button
      @click="richtextEditor.editor.value.chain().focus().toggleBold().run()"
      :class="[
        btnClass,
        richtextEditor.editor.value.isActive('bold')
          ? btnActiveClass
          : btnUnactiveClass,
      ]"
      type="button"
      title="太字"
    >
      B
    </button>

    <button
      @click="richtextEditor.editor.value.chain().focus().toggleItalic().run()"
      :class="[
        btnClass,
        richtextEditor.editor.value.isActive('italic')
          ? btnActiveClass
          : btnUnactiveClass,
      ]"
      type="button"
      title="斜体"
    >
      I
    </button>
  </div>
</template>

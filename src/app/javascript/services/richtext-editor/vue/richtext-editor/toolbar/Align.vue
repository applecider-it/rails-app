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
      @click="
        richtextEditor.editor.value.chain().focus().setTextAlign('left').run()
      "
      :class="[
        btnClass,
        richtextEditor.editor.value.isActive({ textAlign: 'left' })
          ? btnActiveClass
          : btnUnactiveClass,
      ]"
      type="button"
    >
      左
    </button>
    <button
      @click="
        richtextEditor.editor.value.chain().focus().setTextAlign('center').run()
      "
      :class="[
        btnClass,
        richtextEditor.editor.value.isActive({ textAlign: 'center' })
          ? btnActiveClass
          : btnUnactiveClass,
      ]"
      type="button"
    >
      中央
    </button>
    <button
      @click="
        richtextEditor.editor.value.chain().focus().setTextAlign('right').run()
      "
      :class="[
        btnClass,
        richtextEditor.editor.value.isActive({ textAlign: 'right' })
          ? btnActiveClass
          : btnUnactiveClass,
      ]"
      type="button"
    >
      右
    </button>
  </div>
</template>

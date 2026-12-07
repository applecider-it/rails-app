<script setup lang="ts">
import ColumnsIcon from '@/services/ui/vue/icon/ColumnsIcon.vue';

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
  <button
    @click="richtextEditor.editor.value.chain().focus().insertColumns().run()"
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
</template>

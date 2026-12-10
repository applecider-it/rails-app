<script setup lang="ts">
import { computed } from 'vue';

import ClearIcon from '@/services/ui/vue/icon/ClearIcon.vue';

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
  <button
    @click="editor?.chain().focus().unsetAllMarks().clearNodes().run()"
    :class="[toolbarCommon.classes.btn, toolbarCommon.classes.btnUnactive]"
    type="button"
    title="書式クリア"
  >
    <div class="flex items-center">
      <span>書式</span>
      <ClearIcon class="size-4" />
    </div>
  </button>
</template>

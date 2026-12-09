<script setup lang="ts">
import FileIcon from '@/services/ui/vue/icon/FileIcon.vue';

import { useRichtextEditor } from '../../../vue-hook/useRichtextEditor';
import { toolbarCommon } from '../../../richtext-editor/toolbar';

import { addFileToEditor } from '../../../richtext-editor/parts/file';

interface Props {
  richtextEditor: ReturnType<typeof useRichtextEditor>;
}

const props = defineProps<Props>();
</script>

<template>
  <button
    @click="addFileToEditor(richtextEditor.editor)"
    :class="[toolbarCommon.classes.btn, toolbarCommon.classes.btnUnactive]"
    type="button"
    title="ファイル"
  >
    <FileIcon class="size-4" />
  </button>
</template>

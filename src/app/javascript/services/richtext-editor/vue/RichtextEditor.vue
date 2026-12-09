<script setup lang="ts">
import { onMounted } from 'vue';
import { EditorContent } from '@tiptap/vue-3';
import { useRichtextEditor } from '../vue-hook/useRichtextEditor';
import Toolbar from './richtext-editor/Toolbar.vue';

interface Props {
  initialValue: string;
  callback: (val: string) => void;
  heightClass: string | null;
}

const props = defineProps<Props>();

const richtextEditor = useRichtextEditor(props.initialValue, props.callback);

const height = props.heightClass ? props.heightClass : 'h-100';

onMounted(() => {
  //addFile(); // File処理実装時に有効化すると便利
  console.log('RichtextEditor.vue');
  console.log({ ...props });
});

// ref用に展開
const { textareaRef } = richtextEditor;
</script>

<template>
  <div
    class="border border-gray-300 rounded-lg shadow-xs overflow-hidden bg-white"
  >
    <Toolbar :richtextEditor="richtextEditor" />

    <div class="p-4 flex flex-col" :class="[height]">
      <EditorContent
        v-if="!richtextEditor.isCodeView.value"
        :editor="richtextEditor.editor.value"
        class="flex-1 app-typography-richtexteditor focus:outline-hidden overflow-y-auto"
      />
      <textarea
        v-else
        ref="textareaRef"
        v-model="richtextEditor.textareaContent.value"
        class="flex-1 w-full resize-none font-mono text-sm p-2 border border-gray-300 rounded-sm focus:outline-hidden focus:ring-2 focus:ring-blue-500"
        placeholder="HTMLを入力..."
      ></textarea>
    </div>
  </div>
</template>

<style scoped>
/** エディタの枠を非表示にする */
:deep(.tiptap) {
  outline: none;
}
/** prose prose-slateのH2～が先頭にあるときにスペースができるのを防ぐ */
:deep(.tiptap > :first-child) {
  margin-top: 0;
}
</style>

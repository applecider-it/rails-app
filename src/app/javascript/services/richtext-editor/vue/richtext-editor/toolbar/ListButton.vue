<script setup lang="ts">
import { computed } from 'vue';

import ListIcon from '@/services/ui/vue/icon/ListIcon.vue';
import NumIcon from '@/services/ui/vue/icon/NumIcon.vue';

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
      @click="editor?.chain().focus().toggleBulletList().run()"
      :class="[
        toolbarCommon.classes.btn,
        editor?.isActive('bulletList')
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="リスト"
    >
      <ListIcon class="size-4" />
    </button>

    <button
      @click="editor?.chain().focus().toggleOrderedList().run()"
      :class="[
        toolbarCommon.classes.btn,
        editor?.isActive('orderedList')
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="番号付きリスト"
    >
      <NumIcon class="size-4" />
    </button>
  </div>
</template>

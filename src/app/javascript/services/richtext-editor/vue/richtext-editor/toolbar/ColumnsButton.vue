<script setup lang="ts">
import Columns2Icon from '@/services/ui/vue/icon/Columns2Icon.vue';
import Columns3Icon from '@/services/ui/vue/icon/Columns3Icon.vue';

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
      @click="
        richtextEditor.editor.value.chain().focus().insertColumns(2).run()
      "
      :class="[
        toolbarCommon.classes.btn,
        richtextEditor.editor.value.isActive('columns', { count: 2 })
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="2分割"
    >
      <Columns2Icon class="size-4" />
    </button>
    <button
      @click="
        richtextEditor.editor.value.chain().focus().insertColumns(3).run()
      "
      :class="[
        toolbarCommon.classes.btn,
        richtextEditor.editor.value.isActive('columns', { count: 3 })
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="3分割"
    >
      <Columns3Icon class="size-4" />
    </button>
  </div>
</template>

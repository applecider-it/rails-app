<script setup lang="ts">
import AlignRight from '@/services/ui/vue/icon/AlignRight.vue';
import AlignLeft from '@/services/ui/vue/icon/AlignLeft.vue';
import AlignCenter from '@/services/ui/vue/icon/AlignCenter.vue';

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
        richtextEditor.editor.value.chain().focus().setTextAlign('left').run()
      "
      :class="[
        toolbarCommon.classes.btn,
        richtextEditor.editor.value.isActive({ textAlign: 'left' })
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="左揃え"
    >
      <AlignLeft class="size-4" />
    </button>
    <button
      @click="
        richtextEditor.editor.value.chain().focus().setTextAlign('center').run()
      "
      :class="[
        toolbarCommon.classes.btn,
        richtextEditor.editor.value.isActive({ textAlign: 'center' })
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="中央揃え"
    >
      <AlignCenter class="size-4" />
    </button>
    <button
      @click="
        richtextEditor.editor.value.chain().focus().setTextAlign('right').run()
      "
      :class="[
        toolbarCommon.classes.btn,
        richtextEditor.editor.value.isActive({ textAlign: 'right' })
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="右揃え"
    >
      <AlignRight class="size-4" />
    </button>
  </div>
</template>

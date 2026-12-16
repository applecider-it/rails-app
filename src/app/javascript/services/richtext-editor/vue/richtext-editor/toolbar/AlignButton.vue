<script setup lang="ts">
import AlignRightIcon from '@/services/ui/vue/icon/AlignRightIcon.vue';
import AlignLeftIcon from '@/services/ui/vue/icon/AlignLeftIcon.vue';
import AlignCenterIcon from '@/services/ui/vue/icon/AlignCenterIcon.vue';

import { useRichtextEditor } from '../../../vue-hook/useRichtextEditor';
import { toolbarCommon } from '../../../richtext-editor/toolbar';

interface Props {
  richtextEditor: ReturnType<typeof useRichtextEditor>;
}

const props = defineProps<Props>();

const editor = props.richtextEditor.editor;
</script>

<template>
  <div class="flex gap-px">
    <button
      @click="editor?.chain().focus().setTextAlign('left').run()"
      :class="[
        toolbarCommon.classes.btn,
        editor?.isActive({ textAlign: 'left' })
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="左揃え"
    >
      <AlignLeftIcon class="size-4" />
    </button>
    <button
      @click="editor?.chain().focus().setTextAlign('center').run()"
      :class="[
        toolbarCommon.classes.btn,
        editor?.isActive({ textAlign: 'center' })
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="中央揃え"
    >
      <AlignCenterIcon class="size-4" />
    </button>
    <button
      @click="editor?.chain().focus().setTextAlign('right').run()"
      :class="[
        toolbarCommon.classes.btn,
        editor?.isActive({ textAlign: 'right' })
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="右揃え"
    >
      <AlignRightIcon class="size-4" />
    </button>
  </div>
</template>

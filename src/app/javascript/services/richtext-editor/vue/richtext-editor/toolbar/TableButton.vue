<script setup lang="ts">
import TableIcon from '@/services/ui/vue/icon/TableIcon.vue';
import ClearIcon from '@/services/ui/vue/icon/ClearIcon.vue';

import { useRichtextEditor } from '../../../vue-hook/useRichtextEditor';
import { toolbarCommon } from '../../../richtext-editor/toolbar';
import { resetCurrentTableWidths } from '../../../richtext-editor/parts/table';

interface Props {
  richtextEditor: ReturnType<typeof useRichtextEditor>;
}

const props = defineProps<Props>();
</script>

<template>
  <div class="flex gap-px">
    <button
      @click="
        richtextEditor.editor.value
          .chain()
          .focus()
          .insertTable({ rows: 3, cols: 3, withHeaderRow: true })
          .run()
      "
      :class="[toolbarCommon.classes.btn, toolbarCommon.classes.btnUnactive]"
      type="button"
      title="表追加"
    >
      <TableIcon class="size-4" />
    </button>
    <button
      @click="
        richtextEditor.editor.value.chain().focus().addColumnAfter().run()
      "
      :class="[
        toolbarCommon.classes.btn,
        richtextEditor.editor.value.can().addColumnAfter()
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="列追加"
    >
      列+
    </button>
    <button
      @click="richtextEditor.editor.value.chain().focus().deleteColumn().run()"
      :class="[
        toolbarCommon.classes.btn,
        richtextEditor.editor.value.can().deleteColumn()
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="列削除"
    >
      列-
    </button>
    <button
      @click="richtextEditor.editor.value.chain().focus().addRowAfter().run()"
      :class="[
        toolbarCommon.classes.btn,
        richtextEditor.editor.value.can().addRowAfter()
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="行追加"
    >
      行+
    </button>
    <button
      @click="richtextEditor.editor.value.chain().focus().deleteRow().run()"
      :class="[
        toolbarCommon.classes.btn,
        richtextEditor.editor.value.can().deleteRow()
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="行削除"
    >
      行-
    </button>
    <button
      @click="resetCurrentTableWidths(richtextEditor.editor.value)"
      :class="[
        toolbarCommon.classes.btn,
        richtextEditor.editor.value.isActive('table')
          ? toolbarCommon.classes.btnActive
          : toolbarCommon.classes.btnUnactive,
      ]"
      type="button"
      title="幅Reset"
    >
      <div class="flex items-center">
        <span>幅</span>
        <ClearIcon class="size-4" />
      </div>
    </button>
  </div>
</template>

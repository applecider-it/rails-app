<script setup lang="ts">
import { useSlideEditor } from '../../vue-hook/useSlideEditor';

interface Props {
  slideEditor: ReturnType<typeof useSlideEditor>;
}

const props = defineProps<Props>();

const { useGrid } = props.slideEditor.main;
const { addElement } = props.slideEditor.elements;
const { save, load } = props.slideEditor.save;

/** CSSクラス用定数 */
const cssClass = {
  btn: 'px-3 py-1.5 text-sm font-medium bg-slate-100 hover:bg-slate-200 text-slate-700 rounded-md border border-slate-300 transition-colors flex items-center gap-1',
};
</script>

<template>
  <header
    class="h-14 bg-white border-b border-slate-200 px-4 flex items-center gap-3 shadow-sm z-10"
  >
    <button @click="addElement('text')" :class="cssClass.btn">
      <span>＋</span> テキスト追加
    </button>
    <button @click="addElement('shape')" :class="cssClass.btn">
      <span>＋</span> 図形追加
    </button>
    <button @click="save" :class="cssClass.btn">保存</button>
    <button @click="load()" :class="cssClass.btn">読み込み</button>
    <button @click="useGrid = !useGrid" :class="cssClass.btn">
      グリッド {{ useGrid ? '有効' : '無効' }}
    </button>
  </header>
</template>

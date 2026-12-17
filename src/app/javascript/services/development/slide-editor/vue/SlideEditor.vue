<script setup lang="ts">
import { useSlideEditor } from '../vue-hook/useSlideEditor';

import Toolbar from './slide-editor/Toolbar.vue';
import Canvas from './slide-editor/Canvas.vue';
import Property from './slide-editor/Property.vue';

const slideEditor = useSlideEditor();
</script>

<template>
  <div
    class="flex flex-col h-screen select-none font-sans bg-slate-100 text-slate-800"
  >
    <!-- ツールバー -->
    <Toolbar :slideEditor="slideEditor" />

    <div class="flex flex-1 overflow-hidden">
      <!-- 編集キャンバスエリア -->
      <Canvas :slideEditor="slideEditor" />

      <!-- プロパティパネル（右サイドバー） -->
      <Property :slideEditor="slideEditor" />
    </div>
  </div>
</template>

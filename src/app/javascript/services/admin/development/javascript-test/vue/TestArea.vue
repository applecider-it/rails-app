<script setup lang="ts">
/** vueテスト用コンポーネント */

import UIArea from './blocks/UIArea.vue';
import FileModalArea from './blocks/FileModalArea.vue';
import FileModal2Area from './blocks/FileModal2Area.vue';

interface Props {}

const props = defineProps<Props>();

const blockStyle = 'border-gray-600 border p-6 rounded-3xl shadow-lg';
</script>

<template>
  <div class="space-y-7">
    <div :class="blockStyle">
      <UIArea />
    </div>

    <div :class="blockStyle">
      <FileModalArea />
    </div>

    <div :class="blockStyle">
      <FileModal2Area />
    </div>
  </div>

  <div class="mt-5 h-250 bg-gray-300">トーストのスクロールテスト用スペース</div>
</template>

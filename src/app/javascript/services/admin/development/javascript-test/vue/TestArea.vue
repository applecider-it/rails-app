<script setup lang="ts">
/** vueテスト用コンポーネント */

import UIArea from './blocks/UIArea.vue';

interface Props {}

const props = defineProps<Props>();

const blockStyle = 'border-gray-600 border p-6 rounded-3xl shadow-lg';
</script>

<template>
  <div class="space-y-7">
    <div :class="blockStyle">
      <UIArea />
    </div>
  </div>
</template>

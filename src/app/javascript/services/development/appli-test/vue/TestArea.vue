<script setup lang="ts">
/** vueテスト用コンポーネント */

import AppliArea from './blocks/AppliArea.vue';

const blockStyle = 'border-gray-600 border p-6 rounded-3xl shadow-lg';
</script>

<template>
  <div class="space-y-7">
    <div :class="blockStyle">
      <AppliArea />
    </div>
  </div>
</template>

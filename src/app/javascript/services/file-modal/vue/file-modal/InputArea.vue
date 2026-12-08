<script setup lang="ts">
import type { useFileModal } from '../../vue-hook/useFileModal';

interface Props {
  fileModal: ReturnType<typeof useFileModal>;
}

const props = defineProps<Props>();
</script>

<template>
  <h3 class="font-bold my-2">URL指定</h3>

  <div class="my-4 flex flex-wrap gap-1 items-center">
    <div>URL:</div>
    <input
      type="text"
      class="app-form-input w-auto"
      v-model="fileModal.inputValue.value"
    />

    <button
      @click="fileModal.onInputCommit"
      class="app-btn-primary mr-2"
      type="button"
    >
      決定
    </button>
  </div>
</template>

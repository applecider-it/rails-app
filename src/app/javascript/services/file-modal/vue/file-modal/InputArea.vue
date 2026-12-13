<script setup lang="ts">
import type { useFileModal } from '../../vue-hook/useFileModal';

interface Props {
  fileModal: ReturnType<typeof useFileModal>;
}

const props = defineProps<Props>();

const { inputValue, onInputCommit } = props.fileModal.input;
</script>

<template>
  <h3 class="font-bold">URL指定</h3>

  <div class="my-4 flex flex-wrap gap-1 items-center">
    <div>URL:</div>
    <input type="text" class="app-form-input w-auto" v-model="inputValue" />

    <button @click="onInputCommit" class="app-btn-primary mr-2" type="button">
      決定
    </button>
  </div>
</template>

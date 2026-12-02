<script setup lang="ts">
/** vueテスト用コンポーネント */

import ModalArea from './blocks/ModalArea.vue';
import UIArea from './blocks/UIArea.vue';
import FormArea from './blocks/FormArea.vue';
import RespondToArea from './blocks/RespondToArea.vue';
import DateArea from './blocks/DateArea.vue';
import AppliArea from './blocks/AppliArea.vue';
import UploadArea from './blocks/UploadArea.vue';

interface Props {
  formData: any;
}

const props = defineProps<Props>();

const blockStyle = 'border-gray-600 border p-6 rounded-3xl shadow-lg';
</script>

<template>
  <div class="space-y-7">
    <div :class="blockStyle">
      <UIArea />
    </div>

    <div :class="blockStyle">
      <ModalArea />
    </div>

    <div :class="blockStyle">
      <FormArea
        :listVal="formData.list_val"
        :radioVal="formData.radio_val"
        :dateTimeVal="formData.datetime_val"
        :listVals="formData.list_vals"
        :radioVals="formData.radio_vals"
      />
    </div>

    <div :class="blockStyle">
      <RespondToArea />
    </div>

    <div :class="blockStyle">
      <AppliArea />
    </div>

    <div :class="blockStyle">
      <UploadArea />
    </div>

    <div :class="blockStyle">
      <DateArea />
    </div>
  </div>
</template>

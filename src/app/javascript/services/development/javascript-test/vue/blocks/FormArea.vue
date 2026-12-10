<script setup lang="ts">
/** Form動作確認 */

import { ref } from 'vue';

import { sendApi } from '@/services/api/http';

import SubFormArea from './form-area/SubFormArea.vue';
import SubForm2Area from './form-area/SubForm2Area.vue';

import { FormData } from '../../types.js';

interface Props {
  formData: FormData;
}

const props = defineProps<Props>();

const listVal = ref(props.formData.form.list_val);
const radioVal = ref(props.formData.form.radio_val);
const dateTimeVal = ref(props.formData.form.datetime_val);

/** フォームの値の確認 */
const confirmFormValue = () => {
  console.log('confirmFormValue', {
    listVal: listVal.value,
    radioVal: radioVal.value,
    dateTimeVal: dateTimeVal.value,
  });
};

/** フォームの値の送信確認 */
const sendFormValue = async () => {
  console.log('sendFormValue');

  const data = {
    form_data: {
      listVal: listVal.value,
      radioVal: radioVal.value,
      dateTimeVal: dateTimeVal.value,
    },
  };

  const response = await sendApi(
    'POST',
    '/development/javascript_send_test',
    data,
  );
  console.log('response.data', response.data);
};
</script>

<template>
  <div class="app-form">
    <h3 class="app-h3">Form動作確認</h3>

    <div class="mt-5">
      <label for="listVal" class="app-form-label">リスト動作確認</label>
      <select v-model="listVal" id="listVal" class="app-form-input w-auto">
        <option :value="null" key="null">選択してください</option>
        <option
          v-for="[key, value] in formData.list_vals"
          :key="key"
          :value="key"
        >
          {{ value }}
        </option>
      </select>

      <p>選択中: [{{ listVal }}] {{ typeof listVal }}</p>
    </div>

    <div class="mt-5">
      <label class="app-form-label">ラジオボタン動作確認</label>
      <div class="space-x-3">
        <label v-for="[key, value] in formData.radio_vals" :key="key">
          <input type="radio" :value="key" v-model="radioVal" />
          <span>&nbsp;{{ value }}</span>
        </label>
      </div>

      <p>選択中: {{ radioVal }}</p>
    </div>

    <div class="mt-5">
      <label for="dateTimeVal" class="app-form-label">日時動作確認</label>
      <input
        type="datetime-local"
        v-model="dateTimeVal"
        id="dateTimeVal"
        class="app-form-input w-auto"
      />

      <p>選択中: {{ dateTimeVal }}</p>
    </div>

    <div class="mt-5 space-x-2">
      <button @click="confirmFormValue" class="app-btn-secondary">確認</button>
      <button @click="sendFormValue" class="app-btn-secondary">送信</button>
    </div>

    <div class="mt-5 border p-2">
      <div class="font-bold">v-modelなし動作確認</div>
      <div class="mt-5">
        <label for="listVal2" class="app-form-label"
          >リスト動作確認(v-modelなし)</label
        >
        <select
          @change="
            listVal = (
              ($event.target as HTMLSelectElement).options[
                ($event.target as HTMLSelectElement).selectedIndex
              ] as any
            )._value
          "
          id="listVal2"
          class="app-form-input w-auto"
        >
          <option :value="null" key="null" :selected="listVal === null">
            選択してください
          </option>
          <option
            v-for="[key, value] in formData.list_vals"
            :key="key"
            :value="key"
            :selected="listVal === key"
          >
            {{ value }}
          </option>
        </select>

        <p>選択中: [{{ listVal }}] {{ typeof listVal }}</p>
      </div>

      <div class="mt-5">
        <label class="app-form-label">ラジオボタン動作確認(v-modelなし)</label>
        <div class="space-x-3">
          <label v-for="[key, value] in formData.radio_vals" :key="key">
            <input
              type="radio"
              :value="key"
              :checked="radioVal === key"
              @change="radioVal = key"
            />
            <span>&nbsp;{{ value }}</span>
          </label>
        </div>

        <p>選択中: {{ radioVal }}</p>
      </div>

      <div class="mt-5">
        <label for="dateTimeVal2" class="app-form-label"
          >日時動作確認(v-modelなし)</label
        >
        <input
          type="datetime-local"
          :value="dateTimeVal"
          @input="dateTimeVal = ($event.target as HTMLInputElement).value"
          id="dateTimeVal2"
          class="app-form-input w-auto"
        />

        <p>選択中: {{ dateTimeVal }}</p>
      </div>
    </div>

    <div class="mt-5 border-2 p-2">
      <SubFormArea
        :formData="formData"
        v-model:listVal="listVal"
        v-model:radioVal="radioVal"
        v-model:dateTimeVal="dateTimeVal"
      />
    </div>

    <div class="mt-5 border-2 p-2">
      <SubForm2Area
        :formData="formData"
        v-model:listVal="listVal"
        v-model:radioVal="radioVal"
        v-model:dateTimeVal="dateTimeVal"
      />
    </div>

    <div class="mt-5 border-2 p-2">
      <div>呼び出しでv-modelを使わない</div>
      <SubForm2Area
        :formData="formData"
        :listVal="listVal"
        @update:listVal="listVal = $event as any"
        :radioVal="radioVal"
        @update:radioVal="radioVal = $event as any"
        :dateTimeVal="dateTimeVal"
        @update:dateTimeVal="dateTimeVal = $event as any"
      />
    </div>
  </div>
</template>

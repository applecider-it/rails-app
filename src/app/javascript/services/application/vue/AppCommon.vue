<script setup lang="ts">
import { onMounted } from 'vue';

import Toasts from '@/services/ui/vue/message/Toasts.vue';
import Loading from '@/services/ui/vue/message/Loading.vue';
import { useToast } from '@/services/ui/vue-hook/useToast';
import { useLoading } from '@/services/ui/vue-hook/useLoading';
import { setupMessage } from '@/services/ui/message';

const toast = useToast();
const loading = useLoading();

onMounted(() => {
  setupMessage(toast, loading);
});
</script>

<template>
  <div>
    <Toasts :toast="toast" />
    <Loading :loading="loading" />
  </div>
</template>

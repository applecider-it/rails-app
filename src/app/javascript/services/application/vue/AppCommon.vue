<script setup lang="ts">
import { ref, onMounted } from 'vue';

import Toasts from '@/services/ui/vue/message/Toasts.vue';
import Loading from '@/services/ui/vue/message/Loading.vue';
import { useToast } from '@/services/ui/vue-hook/useToast';
import { useLoading } from '@/services/ui/vue-hook/useLoading';
import { setupMessage } from '@/services/ui/message';
import { setupFile } from '@/services/file-modal/file-modal';
import FileModal from '@/services/file-modal/vue/FileModal.vue';
import { useFileModal } from '@/services/file-modal/vue-hook/useFileModal';

const toast = useToast();
const loading = useLoading();

const fileModal = useFileModal();

onMounted(() => {
  setupMessage(toast, loading);
  setupFile(fileModal);
});
</script>

<template>
  <div>
    <FileModal :fileModal="fileModal" />

    <Toasts :toast="toast" />
    <Loading :loading="loading" />
  </div>
</template>

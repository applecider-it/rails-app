import { ref, onMounted } from 'vue';

import { showToast, setIsLoading } from '@/services/ui/message';
import { setupFileDragAndDrop } from '@/services/form/drag-and-drop';

import { createFile } from '../../file-modal/api';

/**
 * アップロード管理
 */
export function useUpload(resetList: () => void) {
  const fileInput = ref<HTMLInputElement | null>(null);
  const dropZone = ref<HTMLElement | null>(null);
  const fileInfo = ref<HTMLElement | null>(null);
  const selectedFile = ref<File | null>(null);

  const handleFileChange = (event: Event) => {
    const input = event.target as HTMLInputElement;
    selectedFile.value = input.files?.[0] ?? null;
  };

  const upload = async () => {
    if (!selectedFile.value) return;

    setIsLoading(true);
    try {
      await createFile(selectedFile.value);

      setIsLoading(false);

      showToast('アップロード完了');

      // ファイル入力をクリア
      selectedFile.value = null;
      fileInput.value.value = '';
      fileInfo.value.textContent = '';

      resetList();
    } catch (error: any) {
      setIsLoading(false);
      
      if (error.response?.status === 422) {
        showToast('アップロード失敗');
        console.error(error.response.data.errors);
      }
    }
  };

  onMounted(() => {
    if (!dropZone.value || !fileInput.value || !fileInfo.value) return;

    const dragoverClass = 'bg-gray-300';

    setupFileDragAndDrop(
      dropZone.value,
      fileInput.value,
      (text) => (fileInfo.value.textContent = text),
      dragoverClass,
    );
  });

  return {
    handleFileChange,
    upload,
    fileInput,
    dropZone,
    fileInfo,
    selectedFile,
  };
}

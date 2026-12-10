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

  const uploadFile = async () => {
    if (!selectedFile.value) return;

    setIsLoading(true);
    try {
      await createFile(selectedFile.value);

      setIsLoading(false);

      showToast('アップロード完了');

      // ファイル入力をクリア
      clear();

      resetList();
    } catch (error: any) {
      setIsLoading(false);

      if (error.response?.status === 422) {
        showToast('アップロード失敗');
        console.error(error.response.data.errors);
      }
    }
  };

  const clear = () => {
    selectedFile.value = null;
    if (fileInput.value) fileInput.value.value = '';
    if (fileInfo.value) fileInfo.value.textContent = '';
  };

  onMounted(() => {
    if (!dropZone.value || !fileInput.value || !fileInfo.value) return;

    // コールバック内ではnull絞り込みが効かないので、ローカル変数に取り出す
    const info = fileInfo.value;
    const dragoverClass = 'bg-gray-300';

    setupFileDragAndDrop(
      dropZone.value,
      fileInput.value,
      (text) => (info.textContent = text),
      dragoverClass,
    );
  });

  return {
    handleFileChange,
    uploadFile,
    fileInput,
    dropZone,
    fileInfo,
    selectedFile,
    clear,
  };
}

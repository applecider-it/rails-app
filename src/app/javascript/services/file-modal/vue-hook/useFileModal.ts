import { ref } from 'vue';
import { useModal } from '@/services/ui/vue-hook/useModal';

import { useList } from './use-file-modal/useList';
import { useUpload } from './use-file-modal/useUpload';

/**
 * ファイル用モーダル
 */
export function useFileModal() {
  const modal = useModal<string>({
    onOpened: async () => {
      setFiles();
    },
  });

  const {
    setFiles,
    onSelectFile,
    files,
    page,
    pageCount,
    hasNext,
    next,
    hasPrev,
    prev,
    resetList,
  } = useList(modal);

  const {
    handleFileChange,
    upload,
    fileInput,
    dropZone,
    fileInfo,
    selectedFile,
  } = useUpload(resetList);

  /** ファイルモーダルを開く */
  const open = async (initialValue: string) => {
    files.value = [];
    page.value = 1;
    pageCount.value = 1;

    return await modal.open(initialValue);
  };

  return {
    modal,
    onSelectFile,
    files,
    open,
    page,
    pageCount,
    hasNext,
    next,
    hasPrev,
    prev,
    handleFileChange,
    upload,
    fileInput,
    dropZone,
    fileInfo,
    selectedFile,
  };
}

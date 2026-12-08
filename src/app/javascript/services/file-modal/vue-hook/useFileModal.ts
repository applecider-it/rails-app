import { ref } from 'vue';
import { useModal } from '@/services/ui/vue-hook/useModal';

import { useList } from './use-file-modal/useList';
import { useUpload } from './use-file-modal/useUpload';
import { useInput } from './use-file-modal/useInput';

import { FileModalValue } from '../types';

/**
 * ファイル用モーダル
 */
export function useFileModal() {
  const modal = useModal<FileModalValue>({
    onOpened: async () => {
      setFiles();
    },
  });

  const {
    setFiles,
    onSelectFile,
    files,
    page,
    paginationMeta,
    changePage,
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

  const { inputValue, onInputCommit } = useInput(modal);

  /** ファイルモーダルを開く */
  const open = async () => {
    files.value = [];
    page.value = 1;
    paginationMeta.value = null;
    inputValue.value = '';

    return await modal.open();
  };

  return {
    modal,
    onSelectFile,
    files,
    open,
    page,
    paginationMeta,
    changePage,
    handleFileChange,
    upload,
    fileInput,
    dropZone,
    fileInfo,
    selectedFile,
    inputValue,
    onInputCommit,
  };
}

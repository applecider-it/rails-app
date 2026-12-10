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
      list.setFiles();
    },
  });

  const list = useList(modal);

  const upload = useUpload(async () => {
    list.resetList();
  });

  const input = useInput(modal);

  /** ファイルモーダルを開く */
  const open = async () => {
    input.clear();
    list.clear();
    upload.clear();

    return await modal.open();
  };

  return {
    modal,
    open,
    list,
    upload,
    input,
  };
}

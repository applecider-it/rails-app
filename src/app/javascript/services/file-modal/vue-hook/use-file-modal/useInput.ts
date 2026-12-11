import { ref } from 'vue';
import { useModal } from '@/services/ui/vue-hook/useModal';
import { getFileName, isImageUrl } from '@/services/data/str';

import { FileModalValue } from '../../types';

/**
 * インプット管理
 */
export function useInput(modal: ReturnType<typeof useModal<FileModalValue>>) {
  const inputValue = ref('');

  /** 入力確定時 */
  const onInputCommit = () => {
    console.log('onInputCommit');
    const url = inputValue.value;
    if (!url) return;
    const title = getFileName(url) || url;
    const isImage = isImageUrl(url);
    modal.value.value = {
      title,
      attached: {
        fileUrl: url,
        downloadUrl: url,
        isImage,
      },
    };
    modal.onCommit();
  };

  const clear = () => {
    inputValue.value = '';
  };

  return {
    inputValue,
    onInputCommit,
    clear,
  };
}

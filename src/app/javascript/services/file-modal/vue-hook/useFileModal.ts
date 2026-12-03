import { ref } from 'vue';
import { useModal } from '@/services/ui/vue-hook/useModal';
import { getFiles } from '../file/api';

import { StoredFile } from '../types';

/**
 * ファイル用モーダル
 */
export function useFileModal() {
  const modal = useModal<string>({
    onOpened: async () => {
      setFiles();
    },
  });

  const page = ref<number>(0);
  const pageCount = ref<number>(0);

  const files = ref<StoredFile[]>([]);

  const loading = ref<boolean>(false);

  /** ファイルを設定 */
  const setFiles = async () => {
    const result = await getFiles(page.value);

    console.log({ result });

    files.value = result.stored_files;
    pageCount.value = result.pagination_meta.total_pages;

    loading.value = false;
  };

  /** ファイル選択時 */
  const onSelectFile = (src: string) => {
    console.log('onSelectImage', src);
    modal.value.value = src;
    modal.onCommit();
  };

  /** ファイルモーダルを開く */
  const open = async (initialValue: string) => {
    files.value = [];
    loading.value = true;
    page.value = 1;
    pageCount.value = 1;

    return await modal.open(initialValue);
  };

  /** 次のページがあるか返す */
  const hasNext = () => {
    return page.value < pageCount.value;
  };

  /** 前のページがあるか返す */
  const hasPrev = () => {
    return page.value > 1;
  };

  /** 次のページに移動 */
  const next = () => {
    loading.value = true;
    page.value++;
    setFiles();
  };

  /** 前のページに移動 */
  const prev = () => {
    loading.value = true;
    page.value--;
    setFiles();
  };

  return {
    modal,
    onSelectFile,
    files,
    open,
    loading,
    page,
    pageCount,
    hasNext,
    next,
    hasPrev,
    prev,
  };
}

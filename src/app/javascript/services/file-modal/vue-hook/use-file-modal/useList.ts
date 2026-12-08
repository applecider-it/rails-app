import { ref } from 'vue';
import { useModal } from '@/services/ui/vue-hook/useModal';

import { setIsLoading } from '@/services/ui/message';

import { cloneJson } from '@/services/data/json';

import { getFiles } from '../../file-modal/api';
import { StoredFile, FileModalValue } from '../../types';

/**
 * リスト管理
 */
export function useList(modal: ReturnType<typeof useModal<FileModalValue>>) {
  const page = ref<number>(0);
  const pageCount = ref<number>(0);

  const files = ref<StoredFile[]>([]);

  /** ファイルを設定 */
  const setFiles = async () => {
    setIsLoading(true);
    const result = await getFiles(page.value);
    setIsLoading(false);

    console.log({ result });

    files.value = result.stored_files;
    pageCount.value = result.pagination_meta.total_pages;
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
  const next = async () => {
    page.value++;
    await setFiles();
  };

  /** 前のページに移動 */
  const prev = async () => {
    page.value--;
    await setFiles();
  };

  /** ファイル選択時 */
  const onSelectFile = (file: StoredFile) => {
    console.log('onSelectImage', cloneJson(file));
    modal.value.value = {
      title: file.title,
      fileUrl: file.file_url,
      downloadUrl: file.download_url,
      isImage: file.is_image,
    };
    modal.onCommit();
  };

  /** 一覧をリセット */
  const resetList = async () => {
    page.value = 1;
    await setFiles();
  };

  return {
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
  };
}

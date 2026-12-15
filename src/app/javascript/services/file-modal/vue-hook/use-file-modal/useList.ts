import { ref } from 'vue';
import { useModal } from '@/services/ui/vue-hook/useModal';

import { setIsLoading } from '@/services/ui/message';
import { PaginationMeta } from '@/services/ui/types';

import { cloneJson } from '@/services/data/json';

import { getFiles } from '../../file-modal/api';
import { StoredFile, FileModalValue } from '../../types';

/**
 * リスト管理
 */
export function useList(modal: ReturnType<typeof useModal<FileModalValue>>) {
  const page = ref<number>(0);
  const paginationMeta = ref<PaginationMeta | null>(null);

  const files = ref<StoredFile[]>([]);

  /** ファイルを設定 */
  const setFiles = async () => {
    setIsLoading(true);
    const response = await getFiles(page.value);
    const result = response.data as {
      pagination_meta: PaginationMeta;
      stored_files: StoredFile[];
    };
    setIsLoading(false);

    traceLog('setFiles result', result);

    files.value = result.stored_files;
    paginationMeta.value = result.pagination_meta;
  };

  /** ページ変更 */
  const changePage = async (p: number) => {
    page.value = p;
    await setFiles();
  };

  /** ファイル選択時 */
  const onSelectFile = (file: StoredFile) => {
    traceLog('onSelectFile', cloneJson(file));
    modal.value.value = {
      title: file.title,
      attached: {
        fileUrl: file.attached.file_url,
        downloadUrl: file.attached.download_url,
        isImage: file.attached.is_image,
      },
    };
    modal.onCommit();
  };

  /** 一覧をリセット */
  const resetList = async () => {
    await changePage(1);
  };

  const clear = () => {
    files.value = [];
    page.value = 0;
    paginationMeta.value = null;
  };

  return {
    setFiles,
    onSelectFile,
    files,
    page,
    paginationMeta,
    changePage,
    resetList,
    clear,
  };
}

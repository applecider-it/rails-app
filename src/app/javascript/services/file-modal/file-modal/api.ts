import { sendApi } from '@/services/api/http';
import { getAppInfo } from '@/services/application/application';

import { PaginationMeta } from '@/services/ui/types';

import { StoredFile } from '../types';

/** ファイル取得 */
export async function getFiles(page: number) {
  console.log('getFiles', { page });

  const data = {
    page,
    //images_only: 1,
  };

  const response = await sendApi(
    'GET',
    getAppInfo().urls.stored_files_index,
    data,
  );

  const result = response.data as {
    pagination_meta: PaginationMeta;
    stored_files: StoredFile[];
  };

  console.log('getFiles result', result);

  return result;
}

/** ファイル登録 */
export async function createFile(file: File) {
  const formData = new FormData();
  formData.append('stored_file[file]', file);
  formData.append(
    'stored_file[description]',
    'ファイルモーダルから追加されました。',
  );

  const result = await sendApi(
    'POST',
    getAppInfo().urls.stored_files_index,
    formData,
    {
      multipart: true,
    },
  );

  console.log('result', result);
  console.log('result.data', result.data);
}

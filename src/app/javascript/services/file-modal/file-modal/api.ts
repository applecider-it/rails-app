import { sendApi } from '@/services/api/http';
import { getAppInfo } from '@/services/application/application';

/** ファイル取得 */
export async function getFiles(page: number) {
  traceLog('getFiles', { page });

  const data = { page };

  const response = await sendApi('GET', getAppInfo().urls.stored_files, data);

  traceLog('getFiles response', response);
  traceLog('getFiles response.data', response.data);

  return response;
}

/** ファイル登録 */
export async function createFile(file: File | null) {
  const formData = new FormData();
  if (file) formData.append('stored_file[file]', file);
  formData.append(
    'stored_file[description]',
    'ファイルモーダルから追加されました。',
  );

  const response = await sendApi(
    'POST',
    getAppInfo().urls.stored_files,
    formData,
    {
      multipart: true,
    },
  );

  traceLog('createFile response', response);
  traceLog('createFile response.data', response.data);
}

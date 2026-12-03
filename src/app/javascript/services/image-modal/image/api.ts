import { sendApi } from '@/services/api/http';
import { getAppInfo } from '@/services/data/html';

/** 画像取得 */
export async function getImages(page: number) {
  console.log('getImages', { page });

  const data = {
    page,
    images_only: 1,
  };

  const response = await sendApi('GET', getAppInfo().stored_files_api_url, data);

  const result = response.data;

  console.log('getImages result', result);

  const list = [];
  for (const row of result.stored_files) {
    list.push(row.file_url);
  }

  return {
    list,
    pageCount: result.pagination_meta.total_pages,
  };
}

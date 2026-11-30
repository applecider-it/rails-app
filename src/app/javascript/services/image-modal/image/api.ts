import { sendApi } from '@/services/api/http';

/** 画像取得 */
export async function getImages(page: number) {
  console.log('getImages', { page });

  const response = await sendApi('GET', '/users/files', { page });

  const data = response.data;

  console.log('getImages result', data);

  const list = [];
  for (const row of data.user_files) {
    list.push(row.file_url);
  }

  return {
    list,
    pageCount: data.pagination_meta.total_pages,
  };
}

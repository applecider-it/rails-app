import { sendApi } from '@/services/api/http';
import { getAppInfo } from '@/services/application/application';

const prefix = getAppInfo().admin_path_prefix;

/** 新しいコメント送信 */
export async function sendComment(target_id: string, content: string) {
  const data = { content, target_id };

  const response = await sendApi('POST', `${prefix}/admin_user_comments`, data);
  traceLog('sendComment response.data', response.data);
}

/** 一覧取得 */
export async function getList(target_id: string, page: number) {
  const response = await sendApi('GET', `${prefix}/admin_user_comments/list`, {
    page,
    target_id,
  });

  return response;
}

/** コメント削除 */
export async function destroyComment(id: number) {
  const response = await sendApi(
    'DELETE',
    `${prefix}/admin_user_comments/${id}`,
    {},
  );
  traceLog('destroyComment response.data', response.data);
}

/** コメント更新 */
export async function updateComment(id: number, content: string) {
  const data = { content };

  const response = await sendApi(
    'PUT',
    `${prefix}/admin_user_comments/${id}`,
    data,
  );
  traceLog('updateComment response.data', response.data);
}

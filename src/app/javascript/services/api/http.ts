import axios from 'axios';

/** sendApi()用オプション */
type SendApiOptions = {
  /** trueの場合は、マルチパート指定 */
  multipart?: boolean;
};

/**
 * APIのhttp関連
 */

/** csrfトークン */
export function csrfToken() {
  const token = document
    .querySelector('meta[name="csrf-token"]')
    ?.getAttribute('content');

  return token;
}

/** JSON通信用のヘッダー */
function jsonRequestHeaders() {
  const token = csrfToken();

  const headers = {
    'X-CSRF-Token': token,
    Accept: 'application/json',
    'Content-Type': 'application/json',
  };

  return headers;
}

/**
 * API送信
 */
export async function sendApi(
  method: string,
  url: string,
  data: any = {},
  options: SendApiOptions = {},
) {
  const headers = jsonRequestHeaders();

  // マルチパート指定の時はContent-Typeを変更
  if (options?.multipart) headers['Content-Type'] = 'multipart/form-data';

  const upperMethod = method.toUpperCase();

  const config = {
    method: upperMethod,
    url,
    headers,
    ...(upperMethod === 'GET' ? { params: data } : { data }),
  };

  traceLog('sendApi', { config });

  const response = await axios.request(config);

  return response;
}

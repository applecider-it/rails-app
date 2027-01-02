import { sendApi, csrfToken } from '@/services/api/http';
import { getAppInfo } from '@/services/application/application';
import { dateFormatByStr } from '@/services/data/date';
import { getCurrentAdminUser } from '@/services/admin/application/application';
import { CurrentAdminUser } from '@/services/admin/application/types';

const prefix = getAppInfo().admin_path_prefix;

const currentAdminUser = getCurrentAdminUser() as CurrentAdminUser;

/**
 * ページロックのセットアップ
 *
 * ドキュメント
 * /documents/features/admin-lock.md
 */
export function setupLock(key: string) {
  traceLog('setupLock', key);

  const token = crypto.randomUUID();

  let enableHide = false;

  /** ページを開いたとき */
  const onPageshow = async () => {
    const response = await sendLock(key, token);

    traceLog('setupLock::onPageshow', response.data);

    const result = response.data;

    if (result.data) {
      // ロックデータがある場合

      if (currentAdminUser.id === result.data.id) {
        // ログイン中の管理者のロックデータの場合

        enableHide = true;
      } else {
        // ログイン中の管理者以外のロックデータの場合

        const message = makeMessage(result);
        if (!confirm(message)) {
          history.back();
        }
      }
    } else {
      // ロックデータがない場合

      enableHide = true;
    }
  };

  /** ページを閉じたとき */
  const onPagehide = async () => {
    if (!enableHide) return;

    sendUnlock(key, token);
  };

  window.addEventListener('pageshow', onPageshow);
  window.addEventListener('pagehide', onPagehide);
}

/** メッセージ作成 */
function makeMessage(result: any) {
  const message =
    '他の人が作業中です。続行しますか？' +
    '\n\n' +
    `作業者: ${result.data.name}` +
    '\n' +
    `アクセス日時: ${dateFormatByStr(result.data.time, 'time-long')}` +
    '\n';

  return message;
}

/** ロック送信 */
async function sendLock(key: string, token: string) {
  const response = await sendApi('POST', `${prefix}/form/lock`, {
    key,
    token,
  });

  return response;
}

/**
 * アンロック送信
 *
 * ページ遷移時などに動かすため、通常のAPIではなくsendBeaconを使う
 */
function sendUnlock(key: string, token: string) {
  const csrf = csrfToken() as string;

  const data = new FormData();
  data.append('authenticity_token', csrf);
  data.append('key', key);
  data.append('token', token);

  // sendBeaconは、POST送信
  navigator.sendBeacon(`${prefix}/form/unlock`, data);
}

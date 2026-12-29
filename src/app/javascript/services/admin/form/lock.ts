import { sendApi, csrfToken } from '@/services/api/http';
import { getAppInfo } from '@/services/application/application';
import { dateFormatByStr } from '@/services/data/date';
import { getCurrentAdminUser } from '@/services/admin/application/application';
import { CurrentAdminUser } from '@/services/admin/application/types';

const prefix = getAppInfo().admin_path_prefix;

/** ページロックのセットアップ */
export function setupLock(key: string) {
  traceLog('setupLock', key);

  const currentAdminUser = getCurrentAdminUser() as CurrentAdminUser;

  let enableHide = false;

  /** ページを開いたとき */
  const onPageshow = async () => {
    const response = await sendApi('POST', `${prefix}/lock`, {
      key,
    });

    traceLog('setupLock::onPageshow', response.data);

    const result = response.data;

    if (result.data) {
      if (currentAdminUser.id === result.data.id) {
        enableHide = true;
      } else {
        const text =
          '他の人が作業中です。続行しますか？' +
          '\n\n' +
          `作業者: ${result.data.name}` +
          '\n' +
          `アクセス日時: ${dateFormatByStr(result.data.time, 'time-long')}` +
          '\n';
        if (!confirm(text)) {
          history.back();
        }
      }
    } else {
      enableHide = true;
    }
  };

  /** ページを閉じたとき */
  const onPagehide = async () => {
    if (!enableHide) return;

    const csrf = csrfToken() as string;

    const data = new FormData();
    data.append('authenticity_token', csrf);
    data.append('key', key);

    // POST送信
    navigator.sendBeacon(`${prefix}/unlock`, data);
  };

  window.addEventListener('pageshow', onPageshow);
  window.addEventListener('pagehide', onPagehide);
}

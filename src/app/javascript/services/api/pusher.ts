import Pusher from 'pusher-js';

import { getAppInfo } from '@/services/application/application';
import { csrfToken } from './http';

const pusherConf = getAppInfo().pusher;

traceLog('pusherConf', pusherConf);

// Pusher(soketi) 接続
export const pusher = new Pusher(pusherConf.key, {
  // soketiの場合は、詳細の指定が必要
  ...(!pusherConf.is_pusher && {
    wsHost: pusherConf.host,
    wsPort: pusherConf.port,
    forceTLS: pusherConf.tls,
  }),
  cluster: pusherConf.cluster,
  disableStats: true,
  channelAuthorization: {
    endpoint: '/pusher/auth',
    transport: 'ajax',
    headers: {
      'X-CSRF-TOKEN': csrfToken(),
    },
  },
});

/** チャンネルIDと詳細の区切り文字 */
export const delimiterString = '---';

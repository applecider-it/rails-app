import Pusher from 'pusher-js';

import { getAppInfo } from '@/services/application/application';

const pusherConf = getAppInfo().pusher;

console.log('pusherConf', pusherConf);

// Pusher(soketi) 接続
export const pusher = new Pusher(pusherConf.key, {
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
      'X-CSRF-TOKEN':
        document.querySelector<HTMLMetaElement>('meta[name="csrf-token"]')
          ?.content ?? '',
    },
  },
});

/** チャンネルIDと詳細の区切り文字 */
export const delimiterString = '---';

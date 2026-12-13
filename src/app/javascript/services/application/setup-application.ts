import './bootstrap/alpinejs';
import './bootstrap/container';
import './bootstrap/window';
import './bootstrap/swiper';
import './bootstrap/pwa';

// 動作確認

traceLog('application init');

import { getCurrentUser, getAppInfo } from './application';

const user = getCurrentUser();
const appInfo = getAppInfo();

traceLog('user', user);
traceLog('appInfo', appInfo);

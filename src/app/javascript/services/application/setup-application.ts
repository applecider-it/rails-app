import './bootstrap/alpinejs';
import './bootstrap/container';
import './bootstrap/window';
import './bootstrap/swiper';
import './bootstrap/pwa';

// 動作確認

console.log('application init');

import { getCurrentUser, getAppInfo } from './application';

const user = getCurrentUser();
const appInfo = getAppInfo();

console.log('user', user);
console.log('appInfo', appInfo);

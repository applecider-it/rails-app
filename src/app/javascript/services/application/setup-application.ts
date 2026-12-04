import './bootstrap/alpinejs';
import './bootstrap/container';
import './bootstrap/window';
import './bootstrap/swiper';

// 動作確認

console.log('application init');

import { getCurrentUser } from './application';

const user = getCurrentUser();

console.log('currentUser', user);

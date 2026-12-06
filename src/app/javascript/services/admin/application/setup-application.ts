import '@/services/application/bootstrap/container';
import '@/services/application/bootstrap/window';

// 動作確認

console.log('admin/application init');

import { getCurrentAdminUser, getAdminInfo } from './application';
import { getAppInfo } from '@/services/application/application';

const adminUser = getCurrentAdminUser();
const adminInfo = getAdminInfo();
const appInfo = getAppInfo();

console.log('adminUser', adminUser);
console.log('adminInfo', adminInfo);
console.log('appInfo', appInfo);

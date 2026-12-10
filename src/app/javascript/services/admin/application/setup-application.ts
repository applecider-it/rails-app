import '@/services/application/bootstrap/container';
import '@/services/application/bootstrap/window';

// 動作確認

console.log('admin/application init');

import { getCurrentAdminUser } from './application';
import { getAppInfo } from '@/services/application/application';

const adminUser = getCurrentAdminUser();
const appInfo = getAppInfo();

console.log('adminUser', adminUser);
console.log('appInfo', appInfo);

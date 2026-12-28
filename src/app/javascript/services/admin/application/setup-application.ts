import './bootstrap/container';
import './bootstrap/window';
import '@/services/application/bootstrap/alpinejs';

// 動作確認

traceLog('admin/application init');

import { getCurrentAdminUser } from './application';
import { getAppInfo } from '@/services/application/application';

const adminUser = getCurrentAdminUser();
const appInfo = getAppInfo();

traceLog('adminUser', adminUser);
traceLog('appInfo', appInfo);

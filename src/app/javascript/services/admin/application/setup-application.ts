import '@/services/application/bootstrap/container';
import '@/services/application/bootstrap/window';

// 動作確認

console.log('admin/application init');

import { getCurrentAdminUser } from './application';

const adminUser = getCurrentAdminUser();
console.log('auth admin user', adminUser);

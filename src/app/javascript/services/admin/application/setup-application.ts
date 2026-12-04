import '@/services/application/bootstrap/container';
import '@/services/application/bootstrap/window';

import { toastConfig } from '@/services/ui/message';

// トースト設定変更
toastConfig().layerTopClass = 'top-13';

// 動作確認

console.log('admin/application init');

import { getCurrentAdminUser } from './application';

const adminUser = getCurrentAdminUser();
console.log('auth admin user', adminUser);

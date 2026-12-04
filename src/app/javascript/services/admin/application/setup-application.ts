import '@/services/application/bootstrap/container';
import '@/services/application/bootstrap/window';

import { toastConfig } from '@/services/ui/message';

toastConfig().layerTopClass = 'top-12';

console.log('admin/application init');

// 動作確認
import { showToast, setIsLoading } from '@/services/ui/message';

import { getCurrentAdminUser } from './application';

const adminUser = getCurrentAdminUser();
console.log('auth admin user', adminUser);

/*
setTimeout(() => {
  showToast('Test');
  //setIsLoading(true);
}, 1000);
 */

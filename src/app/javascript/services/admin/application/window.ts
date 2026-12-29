/**
 * ERBから使える、共通のオブジェクト
 */

import { setupRichtextEditor } from '@/services/richtext-editor/richtext-editor';
import {
  checkFormChanges,
  setIsDirty,
} from '@/services/form/check-form-changes';
import { setupAdminUserComments } from '@/services/admin/admin-user-comment/comment';
import { setupLock } from '@/services/admin/form/lock';

export const App = {
  /** ERBから使える関数 */
  funcs: {
    setupRichtextEditor,
    checkFormChanges,
    setIsDirty,
    setupAdminUserComments,
    setupLock,
  },
};

/**
 * ERBから使える、共通のオブジェクト
 */

import { setupRichtextEditor } from '@/services/richtext-editor/richtext-editor';
import {
  checkFormChanges,
  setIsDirty,
} from '@/services/form/check-form-changes';

export const App = {
  /** ERBから使える関数 */
  funcs: {
    setupRichtextEditor,
    checkFormChanges,
    setIsDirty,
  },
};

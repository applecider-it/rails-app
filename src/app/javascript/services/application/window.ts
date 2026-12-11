/**
 * ERBから使える、共通のオブジェクト
 */

import { setupRichtextEditor } from '@/services/richtext-editor/richtext-editor';
import { setupFileDragAndDrop } from '@/services/form/drag-and-drop';
import { setupPostalCodeSearch } from '@/services/postal-code/postal-code';
import { writeClipboard } from '@/services/system/edit';
import {
  checkFormChanges,
  setIsDirty,
} from '@/services/form/check-form-changes';

export const App = {
  /** ERBから使える関数 */
  funcs: {
    setupRichtextEditor,
    setupFileDragAndDrop,
    setupPostalCodeSearch,
    writeClipboard,
    checkFormChanges,
    setIsDirty,
  },
};

/**
 * ERBから使える、共通のオブジェクト
 */

import { setupFileDragAndDrop } from '@/services/form/drag-and-drop';
import { setupPostalCodeSearch } from '@/services/postal-code/postal-code';
import { writeClipboard } from '@/services/system/edit';

export const App = {
  /** ERBから使える関数 */
  funcs: {
    setupFileDragAndDrop,
    setupPostalCodeSearch,
    writeClipboard,
  },
};

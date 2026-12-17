import { ref } from 'vue';

import { useInteraction } from './use-slide-editor/useInteraction';
import { useElements } from './use-slide-editor/useElements';
import { useEvent } from './use-slide-editor/useEvent';
import { useSave } from './use-slide-editor/useSave';

/**
 * スライドエディター管理用Hook
 */
export function useSlideEditor() {
  const useGrid = ref(true);
  const elements = useElements();

  const interaction = useInteraction(
    () => useGrid,
    () => elements.selectedId,
    () => elements.selectedElement,
  );

  const save = useSave(() => elements.elements);

  useEvent(
    () => elements.selectedId,
    () => elements.deleteSelectedElement(),
  );

  return {
    elements,
    interaction,
    save,
    useGrid,
  };
}

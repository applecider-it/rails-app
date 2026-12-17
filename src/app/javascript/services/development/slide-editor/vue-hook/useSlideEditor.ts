import { useInteraction } from './use-slide-editor/useInteraction';
import { useElements } from './use-slide-editor/useElements';
import { useEvent } from './use-slide-editor/useEvent';
import { useSave } from './use-slide-editor/useSave';

/**
 * スライドエディター管理用Hook
 */
export function useSlideEditor() {
  const elements = useElements();

  const interaction = useInteraction(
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
  };
}

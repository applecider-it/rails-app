import { useMain } from './use-slide-editor/useMain';
import { useInteraction } from './use-slide-editor/useInteraction';
import { useElements } from './use-slide-editor/useElements';
import { useEvent } from './use-slide-editor/useEvent';
import { useSave } from './use-slide-editor/useSave';

/**
 * スライドエディター管理用Hook
 * 
 * useMainに主要な変数をまとめる
 */
export function useSlideEditor() {
  const main = useMain();

  const interaction = useInteraction(main, (id) => elements.selectElement(id));

  const save = useSave(main);

  useEvent(main, () => elements.deleteSelectedElement());

  const elements = useElements(main);

  return {
    elements,
    interaction,
    save,
    main,
  };
}

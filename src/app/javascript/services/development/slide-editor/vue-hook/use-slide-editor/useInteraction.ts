import { reactive, Ref, ComputedRef } from 'vue';

import { SlideElement, InteractionType } from '../../types';

import { GRID_SIZE, snap } from '../../slide-editor/grid';

/**
 * インタラクション管理用Hook
 */
export function useInteraction(
  getUseGrid: () => Ref<boolean>,
  getSelectedId: () => Ref<string | null>,
  getSelectedElement: () => ComputedRef<SlideElement | null>,
) {
  /** 指定したIDの要素を選択状態にする */
  const selectElement = (id: string) => {
    getSelectedId().value = id;
  };

  /** ドラッグおよびリサイズのインタラクション状態を管理するオブジェクト */
  const interactionState = reactive({
    isDragging: false,
    isResizing: false,
    startX: 0,
    startY: 0,
    initialElemX: 0,
    initialElemY: 0,
    initialWidth: 0,
    initialHeight: 0,
  });

  // ドラッグ、リサイズ管理

  /** インタラクションを開始する */
  const startInteraction = (
    e: PointerEvent,
    type: InteractionType,
    el: SlideElement,
  ) => {
    e.stopPropagation();

    interactionState.startX = e.clientX;
    interactionState.startY = e.clientY;

    if (type === 'drag') {
      // ドラッグの時

      selectElement(el.id);

      interactionState.isDragging = true;
      interactionState.initialElemX = el.x;
      interactionState.initialElemY = el.y;
    } else {
      // リサイズの時

      interactionState.isResizing = true;
      interactionState.initialWidth = el.width;
      interactionState.initialHeight = el.height;
    }

    window.addEventListener('pointermove', onPointerMove);
    window.addEventListener('pointerup', stopInteraction);
  };

  /** ポインター移動時に要素の位置やサイズを更新する */
  const onPointerMove = (e: PointerEvent) => {
    const el = getSelectedElement().value;
    if (!el) return;

    const deltaX = e.clientX - interactionState.startX;
    const deltaY = e.clientY - interactionState.startY;

    const useSnap = getUseGrid().value;
    const fit = (v: number) => (useSnap ? snap(v) : v);

    if (interactionState.isDragging) {
      // ドラッグの時

      el.x = fit(interactionState.initialElemX + deltaX);
      el.y = fit(interactionState.initialElemY + deltaY);
    } else if (interactionState.isResizing) {
      // リサイズの時

      el.width = Math.max(40, fit(interactionState.initialWidth + deltaX));
      el.height = Math.max(20, fit(interactionState.initialHeight + deltaY));
    }
  };

  /** ドラッグおよびリサイズのインタラクションを終了する */
  const stopInteraction = () => {
    interactionState.isDragging = false;
    interactionState.isResizing = false;

    window.removeEventListener('pointermove', onPointerMove);
    window.removeEventListener('pointerup', stopInteraction);
  };

  return { startInteraction, gridSize: GRID_SIZE };
}

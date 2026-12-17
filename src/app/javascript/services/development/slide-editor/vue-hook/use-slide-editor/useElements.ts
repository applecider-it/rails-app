import { createSlideElement } from '../../slide-editor/elements';
import { ElementType, SlideElement } from '../../types';

import { useMain } from './useMain';

/**
 * エレメント管理用Hook
 */
export function useElements(main: ReturnType<typeof useMain>) {
  const { selectedId, elements } = main;

  /** キャンバスをクリックした際に選択を解除する */
  const deselect = () => {
    selectedId.value = null;
  };

  /** 指定したIDの要素を選択状態にする */
  const selectElement = (id: string) => {
    selectedId.value = id;
  };

  /** 新しい要素（テキストまたは図形）をスライドに追加する */
  const addElement = (type: ElementType) => {
    const newEl: SlideElement = createSlideElement(type);

    elements.value.push(newEl);
    selectedId.value = newEl.id;
  };

  /** 現在選択されている要素を削除する */
  const deleteSelectedElement = () => {
    if (!selectedId.value) return;

    if (!confirm('選択中の要素を削除しますか？')) return;

    elements.value = elements.value.filter((el) => el.id !== selectedId.value);

    selectedId.value = null;
  };

  /** 選択中の要素を指定した方向へ移動する */
  const moveElement = (position: 'front' | 'back') => {
    if (!selectedId.value) return;

    // 対象のインデックス取得
    const index = elements.value.findIndex((el) => el.id === selectedId.value);

    // 移動が可能な状態か確認
    if (index === -1) return;
    if (position === 'front' && index === elements.value.length - 1) return;
    if (position === 'back' && index === 0) return;

    // 対象を切り出す
    const [removed] = elements.value.splice(index, 1);

    // 切り出した要素を前後に追加
    position === 'front'
      ? elements.value.push(removed)
      : elements.value.unshift(removed);
  };

  return {
    deleteSelectedElement,
    addElement,
    moveElement,
    deselect,
    selectElement,
  };
}

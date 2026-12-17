import { ref, computed, watch } from 'vue';

import { cloneJson } from '@/services/data/json';
import { setIsDirty } from '@/services/form/check-form-changes';

import { SlideElement } from '../../types';

/**
 * メイン
 *
 * 主要な変数をまとめる
 */
export function useMain() {
  /** 変更監視用タイマー */
  let watchTimer: ReturnType<typeof setTimeout> | null = null;

  /** スライド上の全要素を管理するリアクティブな配列（後ろにあるほど手前に描画されます） */
  const elements = ref<SlideElement[]>([]);

  /** 現在選択されている要素のID（未選択の場合は null） */
  const selectedId = ref<string | null>(null);

  /** グリッドフラグ */
  const useGrid = ref(true);

  /** 現在選択されている要素のオブジェクトを返す算出プロパティ */
  const selectedElement = computed(() => {
    if (!selectedId.value) return null;

    return elements.value.find((el) => el.id === selectedId.value) || null;
  });

  // 要素全体の変更を監視し、デバッグ用ログを出力するウォッチャー
  watch(
    elements,
    (newVal) => {
      setIsDirty(true);
      // 変更が入るたびにタイマーをリセットする
      if (watchTimer) clearTimeout(watchTimer);

      watchTimer = setTimeout(() => {
        // JSONに変換
        const json = cloneJson(newVal);
        console.log('【State Updated (Elements)】', json);
      }, 1000);
    },
    { deep: true },
  );

  // 選択IDの変更を監視し、デバッグ用ログを出力するウォッチャー
  watch(selectedId, (newId) => {
    console.log('【Selection Changed】 選択ID:', newId);
  });

  return {
    selectedId,
    elements,
    useGrid,
    selectedElement,
  };
}

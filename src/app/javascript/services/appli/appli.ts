interface NavigatorWithStandalone extends Navigator {
  standalone?: boolean;
}

/** PWA（スタンドアロンモード）として起動しているかどうかを判定する */
export function isPWA() {
  // 標準ブラウザ（Chrome, Edge, Androidなど）の判定
  const isStandalone = window.matchMedia('(display-mode: standalone)').matches;

  // iOS Safari環境の判定
  const nav = window.navigator as NavigatorWithStandalone;
  const isIOSStandalone = nav.standalone === true;

  return isStandalone || isIOSStandalone;
}

/**
 * PWA用のセットアップ
 * 
 * PWAとして動作しているときだけ、外部リンクを別ウィンドウで開く。
 * 
 * document にイベント委譲しているので、Vueが後から描画したリンクにも効く。
 */
export function setupPwa() {
  document.addEventListener('click', (e: MouseEvent) => {
    // PWA（スタンドアロン表示）以外では何もしない。
    // 通常のブラウザでは、ブラウザ標準の挙動に任せる。
    if (!isPWA()) return;

    // すでに別のハンドラが preventDefault している場合は処理しない。
    // <router-link> など、Vue Router が内部遷移として処理したクリックはここで除外される。
    // 併せて、左クリック（button === 0）以外（中クリック・右クリック）も除外する。
    if (e.defaultPrevented || e.button !== 0) return;

    // 修飾キー付きのクリックは、ブラウザ標準の動作（新規タブで開くなど）を
    // ユーザーが意図しているので、邪魔しない。
    if (e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;

    // e.target は EventTarget | null 型で、そのままでは closest が使えない。
    // Element かどうかを確認して、型の絞り込みと実行時の安全性を両立する。
    const target = e.target;
    if (!(target instanceof Element)) return;

    // クリックされた要素から、祖先方向に最も近い <a href> を探す。
    // リンク内の <span> や <img> をクリックした場合でも、親のリンクを取得できる。
    const a = target.closest('a[href]');
    if (!(a instanceof HTMLAnchorElement)) return; // リンク以外のクリックは対象外

    // 相対パスも解決した絶対URLとして解釈する。
    const url = new URL(a.href, location.href);

    // http / https 以外（mailto:, tel:, javascript: など）は対象外。
    // これらは別ウィンドウで開く意味がないので、標準の動作に任せる。
    if (!/^https?:$/.test(url.protocol)) return;

    // 現在のサイトと異なるオリジンなら、外部リンクとみなす。
    if (url.origin !== location.origin) {
      // PWAウィンドウ内での遷移を止めて、
      e.preventDefault();
      // 別ウィンドウ（ブラウザ）で開く。
      // noopener / noreferrer で、開いた先から window.opener 経由の操作や
      // リファラの送信を防ぐ。
      window.open(url.href, '_blank', 'noopener,noreferrer');
    }
  });
}

import Image from '@tiptap/extension-image';

/**
 * style属性を保持できるカスタム画像拡張。
 * 標準のImageはstyle属性をスキーマに持たないため、
 * setContentでHTMLを読み込むとstyleが捨てられてしまう。
 * それを防ぐために、styleを属性として追加している。
 */
export const CustomImage = Image.extend({
  addAttributes() {
    return {
      // 標準のImageが持つ属性（src, alt, titleなど）をそのまま引き継ぐ
      ...this.parent?.(),
      style: {
        // style属性がない画像（新規挿入時など）に付けるデフォルト
        default: 'margin: auto; width: 90%;',
        // HTMLを読み込むとき: img要素のstyle属性をそのまま取り込む
        parseHTML: (element) => element.getAttribute('style'),
        // HTMLを出力するとき: 保持しているstyleをimg要素に付ける
        renderHTML: (attributes) => ({ style: attributes.style }),
      },
    };
  },
}).configure({ inline: true });

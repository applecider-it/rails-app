import { useEditor } from '@tiptap/vue-3';

import { openFile } from '@/services/file-modal/file-modal';

/** エディターにファイルを設置 */
export const addFileToEditor = async (editor: ReturnType<typeof useEditor>) => {
  if (!editor.value) return;

  const fileModalValue = await openFile();

  if (!fileModalValue) return;

  const chain = editor.value.chain().focus();

  if (fileModalValue.attached.isImage) {
    // 画像の場合

    // 画像を追加
    chain
      .setImage({ src: fileModalValue.attached.fileUrl, title: fileModalValue.title })
      .run();
    return;
  }

  // 画像以外の場合

  // ダウンロードリンクを追加
  chain
    .insertContent([
      {
        type: 'text',
        text: fileModalValue.title,
        marks: [
          {
            type: 'link',
            attrs: {
              href: fileModalValue.attached.downloadUrl,
              target: '_blank',
              rel: 'noopener noreferrer',
            },
          },
        ],
      },
      // リンクの後ろに続けて入力できるよう、マークなしの空白を足す
      { type: 'text', text: ' ' },
    ])
    .run();
};

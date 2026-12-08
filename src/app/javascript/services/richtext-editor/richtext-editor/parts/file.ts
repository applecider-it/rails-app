import { useEditor } from '@tiptap/vue-3';

import { openFile } from '@/services/file-modal/file-modal';
import { isImageUrl, getFileName } from '@/services/data/str';

/** エディターにファイルを設置 */
export const addFileToEditor = async (editor: ReturnType<typeof useEditor>) => {
  if (!editor.value) return;
  const url = await openFile('');
  if (!url) return;

  const name = getFileName(url) || url;

  const chain = editor.value.chain().focus();

  if (isImageUrl(url)) {
    chain.setImage({ src: url, title: name }).run();
    return;
  }

  chain
    .insertContent([
      {
        type: 'text',
        text: name,
        marks: [
          {
            type: 'link',
            attrs: {
              href: url,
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

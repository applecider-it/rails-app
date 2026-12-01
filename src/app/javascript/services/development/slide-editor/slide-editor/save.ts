import { sendApi } from '@/services/api/http';

import { SlideElement } from '../types';

/** スライドデータの保存 */
export const saveSlideData = async (json: SlideElement[]) => {
  const response = await sendApi(
    'POST',
    '/development/slide_editor_test_save',
    {
      content: JSON.stringify(json),
    },
  );

  const data = response.data;

  console.log('saveSlideData result', data);
};

/** スライドデータの読み込み */
export const loadSlideData = async () => {
  const response = await sendApi('GET', '/development/slide_editor_test_load');

  const data = response.data;

  console.log('loadSlideData result', data);

  const json = JSON.parse(data.content) as SlideElement[];

  console.log('loadSlideData json', json);

  return json;
};

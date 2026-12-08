/** サーバーから送信されるファイル */
export type StoredFile = {
  id: number;
  title: string;
  created_at: string;
  file_url: string;
  download_url: string;
  is_image: boolean;
  file_name: string;
};

/** ファイルモーダルの戻り値 */
export type FileModalValue = {
  title: string;
  fileUrl: string;
  downloadUrl: string;
  isImage: boolean;
};

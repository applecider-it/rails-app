/** サーバーから送信されるファイル */
export type StoredFile = {
  id: number;
  title: string;
  created_at: string;
  attached: {
    file_url: string;
    download_url: string;
    is_image: boolean;
    file_name: string;
  };
};

/** ファイルモーダルの戻り値 */
export type FileModalValue = {
  title: string;
  attached: {
    fileUrl: string;
    downloadUrl: string;
    isImage: boolean;
  };
};

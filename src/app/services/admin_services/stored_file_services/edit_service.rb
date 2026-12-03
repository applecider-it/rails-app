# frozen_string_literal: true

# ファイル登録関連管理クラス
class AdminServices::StoredFileServices::EditService
  # 登録処理の時の値の更新
  def update_stored_file_attribute(stored_file)
    # タイトル未入力時はアップロードされたファイル名を自動設定
    if stored_file.title.blank? && stored_file.file.attached?
      stored_file.title = stored_file.file.filename.to_s
    end
  end
end

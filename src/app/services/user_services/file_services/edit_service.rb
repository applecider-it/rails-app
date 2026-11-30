# frozen_string_literal: true

# ファイル登録関連管理クラス
class UserServices::FileServices::EditService
  # 登録処理の時の値の更新
  def update_user_file_attribute(user_file)
    # タイトル未入力時はアップロードされたファイル名を自動設定
    if user_file.title.blank? && user_file.file.attached?
      user_file.title = user_file.file.filename.to_s
    end
  end
end

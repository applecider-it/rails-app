# frozen_string_literal: true

# 管理画面　ユーザーファイル一覧関連管理
class AdminServices::UserServices::FileServices::ListService
  # ユーザーのファイル一覧取得
  def get_list(user, page)
    user.user_files
      .includes([:file_attachment])
      .order(id: :desc)
      .page(page)
      .per(5)
  end
end

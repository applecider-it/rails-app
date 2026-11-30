# frozen_string_literal: true

# ファイル一覧関連管理
class UserServices::FileServices::ListService
  # 一覧取得
  def get_list(user, page, images_only)
    @user_files = user
      .user_files
      .includes([:file_attachment])
      .order(created_at: :desc)
      .page(page)
      .per(3)
    
    @user_files = @user_files.images_only if images_only

    @user_files
  end
end

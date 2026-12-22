# frozen_string_literal: true

# 管理画面　管理者一覧関連管理
class AdminServices::AdminUserServices::ListService
  # 一覧取得
  def get_list(keyword)
    AdminUser
      .order(id: :desc)
      .search_by_keyword(keyword)
  end
end

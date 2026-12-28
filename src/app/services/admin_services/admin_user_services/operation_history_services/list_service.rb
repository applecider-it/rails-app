# frozen_string_literal: true

# 管理画面　管理者の操作履歴一覧関連管理
class AdminServices::AdminUserServices::OperationHistoryServices::ListService
  # 管理者の操作履歴一覧取得
  def get_list(admin_user)
    admin_user.operation_histories
      .order(id: :desc)
  end
end

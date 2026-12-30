# frozen_string_literal: true

# 管理画面　管理者操作履歴登録関連管理
class AdminServices::AdminUserServices::OperationHistoryServices::StoreService
  # ログイン後
  def after_login(admin_user, request)
    admin_user.operation_histories.create!(
      operation_type: :login,
      ip_address: request.remote_ip,
      user_agent: request.user_agent
    )
  end

  # ログアウト後
  def after_logout(admin_user, request)
    admin_user.operation_histories.create!(
      operation_type: :logout,
      ip_address: request.remote_ip,
      user_agent: request.user_agent
    )
  end
end

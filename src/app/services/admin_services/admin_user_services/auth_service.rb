# frozen_string_literal: true

# 管理画面　管理者認証関連管理
class AdminServices::AdminUserServices::AuthService
  # ログイン後処理
  def after_login(admin_user, request)
    admin_user.operation_histories.create!(
      operation_type: :login,
      ip_address: request.remote_ip,
      user_agent: request.user_agent
    )
  end

  # ログアウト後処理
  def after_logout(admin_user, request)
    admin_user.operation_histories.create!(
      operation_type: :logout,
      ip_address: request.remote_ip,
      user_agent: request.user_agent
    )
  end
end

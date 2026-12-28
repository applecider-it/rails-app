# 管理者操作履歴管理コントローラー
class Admins::AdminUsers::OperationHistoriesController < Admins::ApplicationController
  before_action :set_admin_user

  # 一覧画面
  def index
    list_service = AdminServices::AdminUserServices::OperationHistoryServices::ListService.new

    operation_histories = list_service.get_list(@admin_user)
    @pagy, @operation_histories = pagy(:offset, operation_histories, limit: 3)
  end

  # カレントデータの取得
  private def set_admin_user
    @admin_user = AdminUser.find(params.expect(:admin_user_id))
  end
end

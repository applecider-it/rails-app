# 管理画面ホームコントローラー
class Admins::HomeController < Admins::ApplicationController
  before_action :authenticate_admin_user!

  def index
  end

  def lock
    lock_service = AdminServices::FormServices::LockService.new(current_admin_user, params["key"])

    render json: lock_service.lock
  end

  def unlock
    lock_service = AdminServices::FormServices::LockService.new(current_admin_user, params["key"])

    render json: lock_service.unlock
  end
end

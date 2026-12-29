# 管理画面ホームコントローラー
class Admins::HomeController < Admins::ApplicationController
  before_action :authenticate_admin_user!

  def index
  end

  def lock
    lock_service = AdminServices::FormServices::LockService.new

    render json: lock_service.lock(current_admin_user, params["key"])
  end

  def unlock
    lock_service = AdminServices::FormServices::LockService.new

    render json: lock_service.unlock(current_admin_user, params["key"])
  end
end

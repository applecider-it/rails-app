# 管理画面ホームコントローラー
class Admins::HomeController < Admins::ApplicationController
  before_action :authenticate_admin_user!

  def index
  end

  def lock
    lock_service = AdminServices::FormServices::LockService.new(
      current_admin_user,
      params["key"],
      params["token"]
    )

    render json: lock_service.lock
  end

  def unlock
    # sleep 3 # リロード時にlock -> unlockになった場合の、動作確認用

    lock_service = AdminServices::FormServices::LockService.new(
      current_admin_user,
      params["key"],
      params["token"]
    )

    render json: lock_service.unlock
  end
end

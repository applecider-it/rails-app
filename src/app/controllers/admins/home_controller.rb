# 管理画面ホームコントローラー
class Admins::HomeController < Admins::BaseController
  before_action :authenticate_admin_user!

  def index
  end
end

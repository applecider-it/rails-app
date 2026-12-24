# 管理画面ホームコントローラー
class Admin::HomeController < Admin::BaseController
  before_action :authenticate_admin_user!

  def index
  end
end

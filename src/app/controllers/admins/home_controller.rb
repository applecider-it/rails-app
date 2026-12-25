# 管理画面ホームコントローラー
class Admins::HomeController < Admins::ApplicationController
  before_action :authenticate_admin_user!

  def index
  end
end

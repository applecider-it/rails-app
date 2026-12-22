class Admin::BaseController < ApplicationController
  layout "admin/layouts/application"

  before_action :authenticate_admin_user!

  # スーパーユーザーを要求
  def app_require_adminuser_superuser!
    head :forbidden unless current_admin_user.superuser?
  end
end

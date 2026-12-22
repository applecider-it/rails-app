class Admin::BaseController < ApplicationController
  layout "admin/layouts/application"

  before_action :authenticate_admin_user!

  # スーパーユーザーを要求
  protected def app_admin_require_superuser!
    head :forbidden unless current_admin_user.superuser?
  end
end

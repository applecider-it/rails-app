# ユーザーファイル管理コントローラー
class Admin::Users::FilesController < Admin::BaseController
  before_action :set_user

  # 一覧画面
  def index
    list_service = AdminServices::UserServices::FileServices::ListService.new

    page = params[:page]
    
    @user_files = list_service.get_list(@user, page)
  end

  # カレントデータの取得
  private def set_user
    @user = User.find(params.expect(:user_id))
  end
end

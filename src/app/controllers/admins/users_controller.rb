# ユーザー管理コントローラー
class Admins::UsersController < Admins::ApplicationController
  before_action :authenticate_admin_user!
  before_action :set_user, only: %i[ edit update destroy restore confirm ]

  # 一覧画面
  def index
    list_service = AdminServices::UserServices::ListService.new

    @keyword = params[:keyword]

    users = list_service.get_list(@keyword)
    @pagy, @users = pagy(:offset, users, limit: 3)
  end

  # 新規作成画面
  def new
    @user = User.new
  end

  # 更新画面
  def edit
  end

  # 新規作成処理
  def create
    @user = User.new(user_params)

    if @user.valid?
      # エラーがないとき

      @user.save!

      redirect_to edit_admin_user_path(@user), notice: t("app.messages.created")
    else
      # エラーがあるとき

      render :new, status: :unprocessable_entity
    end
  end

  # 更新処理
  def update
    edit_service = AdminServices::UserServices::EditService.new

    work_params = user_params

    edit_service.update_params(work_params)

    @user.assign_attributes(work_params)

    if @user.valid?
      # エラーがないとき

      @user.save!

      redirect_to edit_admin_user_path(@user), notice: t("app.messages.updated"), status: :see_other
    else
      # エラーがあるとき

      render :edit, status: :unprocessable_entity
    end
  end

  # 削除処理
  def destroy
    @user.discard!

    redirect_to edit_admin_user_path(@user), notice: t("app.messages.destroyed"), status: :see_other
  end

  # 復元処理
  def restore
    @user.undiscard!

    redirect_to edit_admin_user_path(@user), notice: t("app.messages.restored"), status: :see_other
  end

  # 確認済みにする処理
  def confirm
    @user.confirm
    @user.save!

    redirect_to edit_admin_user_path(@user), notice: t("app.messages.updated"), status: :see_other
  end

  # カレントデータの取得
  private def set_user
    @user = User.find(params.expect(:id))
  end

  # 変更可能な項目だけを絞り込む
  private def user_params
    params.expect(user: [ :name, :email_address, :password, :password_confirmation ])
  end
end

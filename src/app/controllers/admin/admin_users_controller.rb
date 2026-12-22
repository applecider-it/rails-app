# 管理者管理コントローラー
class Admin::AdminUsersController < Admin::BaseController
  before_action :app_admin_require_superuser!
  before_action :set_admin_user, only: %i[
    edit update destroy
    restore send_password_reset unlock_access
  ]

  # 一覧画面
  def index
    list_service = AdminServices::AdminUserServices::ListService.new

    @keyword = params[:keyword]

    admin_users = list_service.get_list(@keyword)
    @pagy, @admin_users = pagy(:offset, admin_users, limit: 3)
  end

  # 新規作成画面
  def new
    @admin_user = AdminUser.new
  end

  # 更新画面
  def edit
  end

  # 新規作成処理
  def create
    @admin_user = AdminUser.new(admin_user_params)

    if @admin_user.valid?
      # エラーがないとき

      @admin_user.save!

      redirect_to edit_admin_admin_user_path(@admin_user), notice: t("app.messages.created")
    else
      # エラーがあるとき

      render :new, status: :unprocessable_entity
    end
  end

  # 更新処理
  def update
    edit_service = AdminServices::AdminUserServices::EditService.new

    work_params = admin_user_params

    edit_service.update_params(work_params)

    @admin_user.assign_attributes(work_params)

    @admin_user.valid?

    edit_service.additional_update_validation(current_admin_user, @admin_user)

    if @admin_user.errors.empty?
      # エラーがないとき

      @admin_user.save!

      redirect_to edit_admin_admin_user_path(@admin_user), notice: t("app.messages.updated"), status: :see_other
    else
      # エラーがあるとき

      render :edit, status: :unprocessable_entity
    end
  end

  # 削除処理
  def destroy
    edit_service = AdminServices::AdminUserServices::EditService.new

    ret = edit_service.destroy_validation(current_admin_user, @admin_user)

    if ret
      redirect_to edit_admin_admin_user_path(@admin_user), alert: ret, status: :see_other
    elsif @admin_user.discard
      redirect_to edit_admin_admin_user_path(@admin_user), notice: t("app.messages.destroyed"), status: :see_other
    else
      redirect_to edit_admin_admin_user_path(@admin_user), alert: @admin_user.errors.full_messages.to_sentence, status: :see_other
    end
  end

  # 復元処理
  def restore
    @admin_user.undiscard!

    redirect_to edit_admin_admin_user_path(@admin_user), notice: t("app.messages.restored"), status: :see_other
  end

  # パスワード再設定メール送信
  def send_password_reset
    @admin_user.send_reset_password_instructions

    redirect_to edit_admin_admin_user_path(@admin_user), notice: t("app.messages.sent"), status: :see_other
  end

  # ロック解除
  def unlock_access
    @admin_user.unlock_access!

    redirect_to edit_admin_admin_user_path(@admin_user), notice: t("app.messages.unlocked"), status: :see_other
  end

  # カレントデータの取得
  private def set_admin_user
    @admin_user = AdminUser.find(params.expect(:id))
  end

  # 変更可能な項目だけを絞り込む
  private def admin_user_params
    params.expect(admin_user: [ :name, :email, :password, :password_confirmation, :superuser ])
  end
end

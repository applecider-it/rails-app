# ユーザーコントローラー
class Accounts::UsersController < ApplicationController
  before_action :authenticate_user!, only: %i[ edit update destroy ]
  before_action :app_redirect_if_signed_in, only: %i[ new create ]
  before_action :set_user, only: %i[ edit update destroy ]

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

      AccountMailer.email_confirmation(@user).deliver_later!

      redirect_to new_account_session_path, notice: t("app.messages.created_and_confirmation")
    else
      # エラーがあるとき

      render :new, status: :unprocessable_entity
    end
  end

  # 更新処理
  def update
    edit_service = UserServices::EditService.new

    work_params = user_params_update

    edit_service.update_params(work_params)

    @user.assign_attributes(work_params)

    if @user.valid?
      # エラーがないとき

      @user.save!

      redirect_to edit_account_user_path, notice: t("app.messages.updated"), status: :see_other
    else
      # エラーがあるとき

      render :edit, status: :unprocessable_entity
    end
  end

  # 削除処理
  def destroy
    @user.discard!

    redirect_to root_path, notice: t("app.messages.destroyed"), status: :see_other
  end

  # カレントデータの取得
  private def set_user
    @user = User.find(current_user.id)
  end

  # 変更可能な項目だけを絞り込む
  private def user_params
    params.expect(user: [ :name, :email_address, :password, :password_confirmation ])
  end
  private def user_params_update
    params.expect(user: [ :name, :password, :password_confirmation ])
  end
end

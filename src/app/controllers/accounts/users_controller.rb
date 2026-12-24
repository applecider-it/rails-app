# ユーザーコントローラー
class Accounts::UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user, only: %i[ edit update destroy ]

  # 更新画面
  def edit
  end

  # 更新処理
  def update
    edit_service = UserServices::EditService.new

    work_params = user_params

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
end

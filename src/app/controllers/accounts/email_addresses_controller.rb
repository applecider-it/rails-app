# メールアドレス更新コントローラー
class Accounts::EmailAddressesController < ApplicationController
  before_action :authenticate_user!, only: %i[ new create ]
  before_action :set_user_by_token, only: %i[ edit update ]
  before_action :set_user, only: %i[ new create ]

  # 回数制限
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> {
    redirect_to new_account_email_address_path, alert: t("app.errors.rate_limit_error")
  }

  # メールアドレス更新メール送信画面
  def new
  end

  # メールアドレス更新メール送信処理
  def create
    @user.assign_attributes(user_params)

    if @user.valid?(:update_email_address)
      # エラーがないとき
      
      @user.save!

      AccountMailer.update_email_address(@user).deliver_later!

      redirect_to new_account_email_address_path, notice: t("app.messages.email_address_update_and_confirm"), status: :see_other
    else
      # エラーがあるとき

      render :new, status: :unprocessable_entity
    end
  end

  # メールアドレス更新画面
  def edit
  end

  # メールアドレス更新処理
  def update
    @user.commit_email_address
    if @user.save
      redirect_to edit_account_user_path, notice: t("app.messages.updated")
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # トークンからユーザー設定
  private def set_user_by_token
    @user = User.kept.confirmed.find_by_token_for!(:email_address, params[:token])
  rescue ActiveSupport::MessageVerifier::InvalidSignature
    redirect_to new_account_email_address_path, alert: t("app.errors.email_address_token_error")
  end

  # カレントデータの取得
  private def set_user
    @user = User.find(current_user.id)
  end

  # 変更可能な項目だけを絞り込む
  private def user_params
    params.expect(user: [ :unconfirmed_email_address ])
  end
end

# 問い合わせフォーム
class ContactsController < ApplicationController
  # 回数制限
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> {
    redirect_to new_contact_path, alert: t("app.errors.rate_limit_error")
  }

  # 問い合わせフォーム画面
  def new
    @contact = Contact.new

    @contact.user = current_user
  end

  # 問い合わせ
  def create
    @contact = Contact.new(contact_params)
    @contact.user = current_user

    if @contact.valid?
      # エラーがないとき

      @contact.save!

      CustomerMailer.contact(@contact).deliver_later!

      redirect_to new_contact_path, notice: t("app.messages.contact_complate")
    else
      # エラーがあるとき

      render :new, status: 422
    end
  end

  # 変更可能な項目だけを絞り込む
  private def contact_params
    params.require(:contact).permit(:name, :email_address, :content)
  end
end
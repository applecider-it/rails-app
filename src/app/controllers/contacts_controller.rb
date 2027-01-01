# 問い合わせフォーム
class ContactsController < ApplicationController
  # 回数制限
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> {
    redirect_to new_contact_path, alert: t("app.errors.rate_limit_error")
  }

  # 問い合わせフォーム画面
  def new
    @contact_form = ContactForm.new

    @contact_form.set_user(current_user) if current_user
  end

  # 問い合わせ
  def create
    @contact_form = ContactForm.new(contact_form_params)

    if @contact_form.valid?
      # エラーがないとき

      CustomerMailer.contact(@contact_form.attributes, current_user).deliver_later!

      redirect_to new_contact_path, notice: t("app.messages.contact_complate")
    else
      # エラーがあるとき

      render :new, status: 422
    end
  end

  # 変更可能な項目だけを絞り込む
  private def contact_form_params
    params.require(:contact).permit(:name, :email_address, :message)
  end
end
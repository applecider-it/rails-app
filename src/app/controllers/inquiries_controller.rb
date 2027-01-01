# 問い合わせフォーム
class InquiriesController < ApplicationController
  # 回数制限
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> {
    redirect_to new_inquiry_path, alert: t("app.errors.rate_limit_error")
  }

  # 問い合わせフォーム画面
  def new
    @inquiry = Inquiry.new

    @inquiry.user = current_user
  end

  # 問い合わせ
  def create
    @inquiry = Inquiry.new(inquiry_params)
    @inquiry.user = current_user

    if @inquiry.valid?
      # エラーがないとき

      @inquiry.save!

      CustomerMailer.inquiry(@inquiry).deliver_later!

      redirect_to new_inquiry_path, notice: t("app.messages.inquiry_complate")
    else
      # エラーがあるとき

      render :new, status: 422
    end
  end

  # 変更可能な項目だけを絞り込む
  private def inquiry_params
    params.require(:inquiry).permit(:name, :email_address, :content)
  end
end

# 顧客用メーラー
class CustomerMailer < ApplicationMailer
  # お問い合わせメール
  def inquiry(inquiry_attributes, user)
    @inquiry = InquiryForm.new(inquiry_attributes)
    @user = user

    mail to: Rails.application.config.x.inquiry_email_address,
      reply_to: @inquiry.email_address,
      subject: default_i18n_subject(name: @inquiry.name)
  end
end

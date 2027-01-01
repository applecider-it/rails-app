# 顧客用メーラー
class CustomerMailer < ApplicationMailer
  # お問い合わせメール
  def inquiry(inquiry)
    @inquiry = inquiry

    mail to: "admin@example.com",
      reply_to: @inquiry.valid_email_address,
      subject: default_i18n_subject(name: @inquiry.valid_name)
  end
end

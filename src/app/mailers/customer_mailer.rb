# 顧客用メーラー
class CustomerMailer < ApplicationMailer
  # お問い合わせメール
  def contact(contact)
    @contact = contact

    mail to: "admin@example.com",
      reply_to: @contact.valid_email_address,
      subject: default_i18n_subject(name: @contact.valid_name)
  end
end

# 顧客用メーラー
class CustomerMailer < ApplicationMailer
  # お問い合わせメール
  def contact(contact_form_attributes)
    @contact_form = ContactForm.new(contact_form_attributes)

    mail to: "admin@example.com",
      reply_to: @contact_form.email_address,
      subject: default_i18n_subject(name: @contact_form.name)
  end
end

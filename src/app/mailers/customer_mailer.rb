# 顧客用メーラー
class CustomerMailer < ApplicationMailer
  # お問い合わせメール
  def inquiry(inquiry_attributes)
    Rails.logger.info "inquiry_attributes: #{inquiry_attributes.inspect}"
    @inquiry = InquiryForm.new(inquiry_attributes)

    # 管理者向け情報
    @info = "type: " + (@inquiry.user ? "user: #{@inquiry.user.id}" : "guest")

    mail to: Rails.application.config.x.inquiry_email_address,
      reply_to: @inquiry.valid_email_address,
      subject: default_i18n_subject(name: @inquiry.valid_name)
  end
end

# frozen_string_literal: true

# 問い合わせフォーム
class InquiryForm
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :name, :string
  attribute :email_address, :string
  attribute :content, :string

  validates :name, presence: true
  validates :email_address,
    presence: true,
    format: { with: URI::MailTo::EMAIL_REGEXP, allow_blank: true }
  validates :content, presence: true, length: { maximum: 2000 }

  def set_user(user)
    self.name = user.name
    self.email_address = user.email_address
  end
end

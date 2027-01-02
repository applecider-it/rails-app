# frozen_string_literal: true

# 問い合わせフォーム
class InquiryForm
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :name, :string
  attribute :email_address, :string
  attribute :content, :string
  attribute :user

  validates :name, presence: true,
    unless: :user

  validates :email_address,
    presence: true,
    format: { with: URI::MailTo::EMAIL_REGEXP, allow_blank: true },
    unless: :user

  validates :content, presence: true, length: { maximum: 2000 }

  def valid_name = user ? user.name : name
  def valid_email_address = user ? user.email_address : email_address
end

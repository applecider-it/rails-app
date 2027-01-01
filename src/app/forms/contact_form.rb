# 問い合わせフォーム
class ContactForm
  include ActiveModel::Model
  # ActiveModelではIDがないためキューに積めないのでこれが必要
  include ActiveModel::Attributes

  attribute :name, :string
  attribute :email_address, :string
  attribute :message, :string

  validates :name, presence: true, length: { maximum: 50 }
  validates :email_address,
    presence: true,
    format: { with: URI::MailTo::EMAIL_REGEXP, allow_blank: true }
  validates :message, presence: true, length: { maximum: 2000 }

  # ユーザー情報をフォームに反映
  def set_user(user)
      self.name = user.name
      self.email_address = user.email_address
  end
end
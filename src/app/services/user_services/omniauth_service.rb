# frozen_string_literal: true

# ユーザーOmniauth関連管理クラス
class UserServices::OmniauthService
  # omniauth認証
  def from_omniauth(auth)
    email = auth.info.email

    user = User.find_by(provider: auth.provider, uid: auth.uid) ||
           User.find_by(email_address: email) ||
           User.new

    user.provider = auth.provider
    user.uid = auth.uid
    user.email_address = email if user.email_address.blank?
    # パスワードがない場合は、安全なランダムな文字列（20文字）を生成
    user.password = SecureRandom.base58(32) if user.password_digest.blank?
    user.name = auth.info.name if user.name.blank? && auth.info.name.present?

    user.confirm

    user.save!

    user
  end
end

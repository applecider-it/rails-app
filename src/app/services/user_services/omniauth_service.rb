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
    user.name = auth.info.name if user.name.blank? && auth.info.name.present?

    # パスワードがないか、確認されていないアカウントの場合は、安全なランダムな文字列（20文字）を生成
    # 
    # 確認されていないアカウントの場合にクリアしないといけない理由
    #
    # 1. 誰かが人のメールアドレスで作成
    # 2. そのメールアドレスの人が、グーグル認証で通る
    # 3. 「誰か」が、パスワードでログインできてしまう。
    user.password = SecureRandom.base58(32) if user.password_digest.blank? || !user.confirmed?

    user.confirm

    user.save!

    user
  end
end

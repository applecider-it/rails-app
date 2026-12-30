# frozen_string_literal: true

# ユーザーOmniauth関連管理クラス
class UserServices::OmniauthService
  # omniauth認証
  def from_omniauth(auth)
    email = auth.info.email

    user = User.find_by(provider: auth.provider, uid: auth.uid)

    # 削除済みの場合は不可
    return { user: nil, type: :discarded } if user && user.discarded?

    # 登録済みの場合はそのまま返す
    return { user: user, type: :exists } if user

    # 同じメールアドレスがある場合は不可
    user = User.find_by(email_address: email)
    return { user: nil, type: :email_exists } if user

    # 新規外部認証ユーザー

    user = User.new

    user.provider = auth.provider
    user.uid = auth.uid
    user.email_address = email
    user.name = auth.info.name.present? ? auth.info.name : "新規ユーザー"

    # 安全なランダムな文字列（20文字）を生成
    user.password = SecureRandom.base58(32)

    user.confirm

    user.save!

    { user: user, type: :new }
  end
end

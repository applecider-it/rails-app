# frozen_string_literal: true

# ユーザーOmniauth関連管理クラス
#
# 有効なプロバイダー
# - Google認証
class UserServices::OmniauthService
  # omniauth認証
  def from_omniauth(auth)
    email = auth.info.email

    # 最初に外部認証されているかを確認
    user = User.find_by(provider: auth.provider, uid: auth.uid)

    # 無効な登録済みユーザーの場合は不可
    return { user: nil, type: :discarded } if user && user.discarded?

    # 有効な登録済みユーザーの場合はそのまま返す
    return { user: user, type: :exists } if user

    # 同じメールアドレスがある場合は不可
    # これを弾かないと、なりすましができてしまうので注意
    user = User.find_by(email_address: email)
    return { user: nil, type: :email_exists } if user

    # 新規外部認証ユーザー

    user = User.new

    user.provider = auth.provider
    user.uid = auth.uid
    user.email_address = email
    user.name = auth.info.name.present? ? auth.info.name : "新規ユーザー"

    # 安全なランダムな文字列（32文字）を生成
    user.password = SecureRandom.base58(32)

    # この時点で、メール確認済みにする
    user.confirm

    user.save!

    { user: user, type: :new }
  end
end

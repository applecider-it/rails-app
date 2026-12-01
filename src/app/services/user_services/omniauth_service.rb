# frozen_string_literal: true

# ユーザーOmniauth関連管理クラス
class UserServices::OmniauthService
  # omniauth認証
  def from_omniauth(auth)
    email = auth.info.email

    user = User.find_by(provider: auth.provider, uid: auth.uid) ||
           User.find_by(email: email) ||
           User.new

    user.provider = auth.provider
    user.uid = auth.uid
    user.email = email if user.email.blank?
    # パスワードがない場合は、安全なランダムな文字列（20文字）を生成
    user.password = Devise.friendly_token[0, 20] if user.encrypted_password.blank?
    user.name = auth.info.name if user.name.blank? && auth.info.name.present?

    # 新規ユーザー（まだDBにないレコード）だけ確認メールをスキップして確認済みにする
    if user.new_record?
      user.skip_confirmation!
    end

    user.save!

    # すでにDBに存在し、かつ未確認だった既存ユーザーの場合は confirmed_at を確定させる
    if !user.confirmed?
      user.confirm
    end

    user
  end
end

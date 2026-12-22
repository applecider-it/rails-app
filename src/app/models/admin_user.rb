# frozen_string_literal: true

# 管理者モデル
#
# ドキュメント
# /documents/models/admin_user.md
class AdminUser < ApplicationRecord
  include Discard::Model

  devise :database_authenticatable,
         :recoverable, :validatable,
         :timeoutable, :lockable, :trackable

  validates :name, presence: true
  validate :keep_last_superuser, on: :update

  before_discard :before_discard_proccess

  # キーワード検索用スコープ
  scope :search_by_keyword, ->(keyword) {
    return all if keyword.blank?

    pattern = "%#{sanitize_sql_like(keyword)}%"

    where("admin_users.email LIKE :q OR admin_users.name LIKE :q", q: pattern)
  }

  # ログイン可能かチェック
  #
  # Devise が内部で使ってるメソッド
  def active_for_authentication?
    super && !discarded?
  end

  # アカウントが無効な理由のメッセージに使われるキーを返す
  #
  # 言語ファイルの、devise.failure.{returnvalue}を表示
  #
  # Devise が内部で使ってるメソッド
  def inactive_message
    discarded? ? :deleted_account : super
  end

  # メーラーを設定
  #
  # Devise が内部で使ってるメソッド
  def devise_mailer
    AdminUserDeviseMailer
  end

  # 失敗できるログイン回数
  #
  # Devise が内部で使ってるメソッド
  def self.maximum_attempts
    3
  end

  # タイムアウトまでの時間
  #
  # Devise が内部で使ってるメソッド
  def timeout_in
    if Rails.env.development?
      1.week
      # 1.second  # 動作確認用
    else
      30.minutes
    end
  end

  # アンロック方法
  #
  # Devise が内部で使ってるメソッド
  def self.unlock_strategy
    # 完全に無効化して、管理画面からしか復旧できないようにする
    :none
  end

  # 最後のスーパーユーザーの権限は外せない
  private def keep_last_superuser
    # superuserがtrueからfalseに変わろうとしている場合以外は、ここで処理を終える
    return unless will_save_change_to_superuser?(from: true, to: false)

    return unless last_superuser?

    errors.add(:superuser, :last_superuser)
  end

  # 最後のスーパーユーザーは無効化・削除できない
  private def before_discard_proccess
    return unless last_superuser?

    errors.add(:base, :last_superuser_deactivation)
    throw :abort
  end

  # 有効な唯一のスーパーユーザーか
  private def last_superuser?
    superuser_in_database && kept? && # DBの状態が有効なスーパーユーザー
      !AdminUser.kept.where(superuser: true).where.not(id: id).exists?  # 他にスーパーユーザーがいない
  end
end

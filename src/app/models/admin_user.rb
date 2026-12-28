# frozen_string_literal: true

# 管理者モデル
#
# ドキュメント
# /documents/models/admin_user.md
class AdminUser < ApplicationRecord
  has_secure_password
  include Discard::Model

  has_many :operation_histories, class_name: "AdminUserOperationHistory"
  has_many :comments, class_name: "AdminUserComment"

  validates :name, presence: true
  validates :email_address,
    presence: true,
    format: { with: URI::MailTo::EMAIL_REGEXP, allow_blank: true },
    uniqueness: true
  validate :keep_last_superuser, on: :update

  # パスワードリセットの時だけ入力チェック
  validates :password, :password_confirmation, presence: true, on: :password_reset

  before_discard :before_discard_proccess

  # キーワード検索用スコープ
  scope :search_by_keyword, ->(keyword) {
    return all if keyword.blank?

    pattern = "%#{sanitize_sql_like(keyword)}%"

    where("admin_users.email_address LIKE :q OR admin_users.name LIKE :q", q: pattern)
  }

  # 最後のスーパーユーザーの権限は外せない
  private def keep_last_superuser
    # superuserがtrueからfalseに変わろうとしている場合以外は、ここで処理を終える
    return unless will_save_change_to_superuser?(from: true, to: false)

    return unless last_superuser?

    errors.add(:superuser, :last_superuser)
  end

  # 論理削除前処理
  private def before_discard_proccess
    # 最後のスーパーユーザーは無効化・削除できない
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

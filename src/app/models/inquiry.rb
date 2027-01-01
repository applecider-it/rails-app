# frozen_string_literal: true

# 問い合わせモデル
#
# ドキュメント
# /documents/models/inquiry.md
class Inquiry < ApplicationRecord
  include Discard::Model

  belongs_to :user, optional: true

  enum :status, { unprocessed: 1, in_progress: 2, completed: 3 }, prefix: true, validate: true

  validates :name, :email_address, presence: true, unless: :user
  
  validates :name, length: { maximum: 50 }
  validates :email_address,
    format: { with: URI::MailTo::EMAIL_REGEXP, allow_blank: true }
  validates :content, presence: true, length: { maximum: 2000 }

  # キーワード検索用スコープ
  scope :search_by_keyword, ->(keyword) {
    return all if keyword.blank?

    search_columns = %w[
      inquiries.email_address
      inquiries.name
      inquiries.content
      users.email_address
      users.name
    ].freeze

    pattern = "%#{sanitize_sql_like(keyword)}%"
    conditions = search_columns.map { |column| "#{column} LIKE :q" }.join(" OR ")

    left_joins(:user).where(conditions, q: pattern)
  }

  # ステータスのハッシュ
  def self.status_labels
    statuses.keys.index_with { |key| I18n.t("app.models.inquiry.statuses.#{key}") }
  end

  # 有効な名前
  def valid_name
    user ? user.name : name
  end

  # 有効なメールアドレス
  def valid_email_address
    user ? user.email_address : email_address
  end

  # 表示用のラベル
  def status_label
    I18n.t("app.models.inquiry.statuses.#{status}")
  end

  # 一覧用テキスト
  def excerpt(length:)
    DataServices::RichtextService.excerpt(content, length: length)
  end
end

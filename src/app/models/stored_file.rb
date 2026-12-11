# frozen_string_literal: true

# ファイルモデル
#
# ドキュメント
# /documents/models/stored_file.md
class StoredFile < ApplicationRecord
  has_one_attached :file # Active Storageでファイルを1つ紐付け

  validates :title, presence: true
  validates :file, presence: true
  validate :file_size_validation

  # キーワード検索用スコープ
  scope :search_by_keyword, ->(keyword) {
    return all if keyword.blank?

    pattern = "%#{sanitize_sql_like(keyword)}%"

    left_joins(file_attachment: :blob)
      .where(
        "stored_files.title LIKE :q OR stored_files.description LIKE :q OR active_storage_blobs.filename LIKE :q",
        q: pattern
      )
  }

  # 画像だけに絞るスコープ
  scope :images_only, -> {
    joins(:file_blob)
      .where("active_storage_blobs.content_type LIKE ?", "image/%")
  }

  # ファイルサイズ確認
  private def file_size_validation
    if file.attached? && file.blob.byte_size > 10.megabytes
      errors.add(:file, "は10MB以下にしてください")
    end
  end
end

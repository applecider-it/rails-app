# frozen_string_literal: true

# ユーザーファイルモデル
# 
# ドキュメント
# /documents/models/user_file.md
class UserFile < ApplicationRecord
  belongs_to :user
  has_one_attached :file # Active Storageでファイルを1つ紐付け

  validates :title, presence: true
  validates :file, presence: true
  validate :file_size_validation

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

  # JSONで出力可能な項目
  def self.public_json_attributes
    %i[id title created_at]
  end
end

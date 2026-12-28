# frozen_string_literal: true

# 管理者コメントモデル
#
# ドキュメント
# /documents/models/admin_user_comment.md
class AdminUserComment < ApplicationRecord
  include Discard::Model

  belongs_to :admin_user

  validates :content, presence: true
end

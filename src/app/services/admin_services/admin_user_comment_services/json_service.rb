# frozen_string_literal: true

# 管理画面　管理者のコメントJson関連管理
class AdminServices::AdminUserCommentServices::JsonService
  # 一覧をJSONに変換
  def to_list_json(comments)
    comments.as_json(
      only: %i[id content created_at],
      include: {
        admin_user: { only: %i[id name] }
      }
    )
  end
end

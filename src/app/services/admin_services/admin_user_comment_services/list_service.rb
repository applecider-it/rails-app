# frozen_string_literal: true

# 管理画面　管理者のコメント一覧関連管理
class AdminServices::AdminUserCommentServices::ListService
  # 一覧用のオブジェクト
  def get_list(target_id)
    AdminUserComment
      .kept
      .includes(:admin_user)
      .where(target_id: target_id)
      .order(id: :desc)
  end
end

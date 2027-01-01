# frozen_string_literal: true

# 管理画面　問い合わせ一覧関連管理
class AdminServices::InquiryServices::ListService
  # 一覧取得
  def get_list(keyword)
    Inquiry
      .includes(:user)
      .order(id: :desc)
      .search_by_keyword(keyword)
  end
end

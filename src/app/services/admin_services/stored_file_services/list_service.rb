# frozen_string_literal: true

# ファイル一覧関連管理
class AdminServices::StoredFileServices::ListService
  # 一覧取得
  def get_list(page, images_only, keyword, format)
    @stored_files = StoredFile
      .includes([ :file_attachment ])
      .order(id: :desc)
      .search_by_keyword(keyword)
      .page(page)
      .per(format == :json ? 3 : 5)

    @stored_files = @stored_files.images_only if images_only

    @stored_files
  end
end

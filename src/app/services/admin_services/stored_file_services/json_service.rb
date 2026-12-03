# frozen_string_literal: true

# ファイルJSON関連管理
class AdminServices::StoredFileServices::JsonService
  # 一覧をJSONに変換
  def to_list_json(view_context, stored_files)
    stored_files_json = stored_files.map do |stored_file|
      attrs = stored_file.as_json(only: StoredFile.public_json_attributes)
      attrs.merge(
        file_url: stored_file.file.attached? ? view_context.rails_blob_path(stored_file.file, disposition: "inline") : nil,
        download_url: stored_file.file.attached? ? view_context.rails_blob_path(stored_file.file, disposition: "attachment") : nil,
        is_image: stored_file.file.image?,
      )
    end

    stored_files_json
  end
end

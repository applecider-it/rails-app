# frozen_string_literal: true

# ファイルJSON関連管理
class AdminServices::StoredFileServices::JsonService
  # 一覧をJSONに変換
  def to_list_json(view_context, stored_files)
    stored_files.map do |stored_file|
      file = stored_file.file

      stored_file.as_json(only: %i[id title created_at]).merge(
        attached: {
          file_url: view_context.rails_blob_path(file, disposition: "inline"),
          download_url: view_context.rails_blob_path(file, disposition: "attachment"),
          is_image: file.image?,
          file_name: file.filename.to_s
        }
      )
    end
  end
end

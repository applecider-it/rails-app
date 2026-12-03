# frozen_string_literal: true

# ファイルJSON関連管理
class AdminServices::StoredFileServices::JsonService
  # 一覧をJSONに変換
  def to_list_json(view_context, stored_files)
    stored_files.map do |stored_file|
      file = stored_file.file
      attached = file.attached?

      stored_file.as_json(only: StoredFile.public_json_attributes).merge(
        file_url: attached ? view_context.rails_blob_path(file, disposition: "inline") : nil,
        download_url: attached ? view_context.rails_blob_path(file, disposition: "attachment") : nil,
        is_image: attached && file.image?,
        file_name: attached ? file.filename.to_s : nil
      )
    end
  end
end
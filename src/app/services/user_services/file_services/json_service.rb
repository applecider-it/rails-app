# frozen_string_literal: true

# ファイルJSON関連管理
class UserServices::FileServices::JsonService
  # 一覧をJSONに変換
  def to_list_json(view_context, user_files)
    files_json = user_files.map do |user_file|
      attrs = user_file.as_json(only: UserFile.public_json_attributes)
      attrs.merge(
        file_url: user_file.file.attached? ? view_context.rails_blob_path(user_file.file, disposition: "inline") : nil,
        download_url: user_file.file.attached? ? view_context.rails_blob_path(user_file.file, disposition: "attachment") : nil
      )
    end

    files_json
  end
end

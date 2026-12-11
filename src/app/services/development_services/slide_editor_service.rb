# frozen_string_literal: true

# スライドエディターの管理（ダミー）
class DevelopmentServices::SlideEditorService
  # ダミーデータの保存場所
  def self.file_path = Rails.root.join("tmp", "slide_editor.json")

  # ロード
  def load
    path = self.class.file_path

    return default_data unless File.exist?(path)

    raw = File.read(path, encoding: "UTF-8")
    return default_data if raw.blank?

    raw
  end

  # セーブ
  def save(content)
    path = self.class.file_path

    File.write(path, content, encoding: "UTF-8")
    true
  end

  # 初期値
  private def default_data
    "[]"
  end
end

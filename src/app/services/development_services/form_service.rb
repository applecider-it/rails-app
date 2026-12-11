# frozen_string_literal: true

# 開発者向けページのFormテスト管理
class DevelopmentServices::FormService
  class DevelopmentServicesFormServiceTestForm
    include ActiveModel::Model

    attr_accessor :list_val, :radio_val, :datetime_val

    validates :list_val, presence: true
    validates :radio_val, presence: true
    validates :datetime_val, presence: true
  end

  # テスト用フォームデータ
  def form_data
    form = DevelopmentServicesFormServiceTestForm.new
    form.list_val = 2
    form.radio_val = "val1"
    form.datetime_val = "2026-02-15T14:30"

    list_vals = {
      1 => "No. 1",
      2 => "No. 2",
      3 => "No. 3"
    }
    radio_vals = {
      "val1" => "Value 1",
      "val2" => "Value 2"
    }

    {
      form: form,
      list_vals: list_vals,
      radio_vals: radio_vals
    }
  end

  # リッチテキストエディター用データ
  def initail_content
    '<h1>見出し</h1>
<p>こんにちは！<strong>リッチテキストエディタ</strong>へようあこそ。</p>
<ol>
  <li><p>箇条書き１</p></li>
  <li><p>箇条書き２</p></li>
</ol>
<p></p>'
  end

  # アップロードテスト
  def upload_test(uploaded_file)
    file_name = uploaded_file.original_filename
    file_content = uploaded_file.read

    File.open(Rails.root.join("tmp", "upload_test___" + file_name), "wb") do |file|
      file.write(file_content)
    end
  end
end

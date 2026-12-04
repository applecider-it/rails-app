# frozen_string_literal: true

# Kaminari（ページネーション）の設定
Kaminari.configure do |config|
  # 1ページあたりの表示件数（デフォルト: 25）
  # config.default_per_page = 25

  # per パラメータで指定できる1ページあたりの最大件数（デフォルト: nil = 無制限）
  # config.max_per_page = nil

  # 現在ページの前後に表示するページ数（内側ウィンドウ、デフォルト: 4）
  # 例: window = 2、現在ページ10 なら 8〜12 を表示
  # config.window = 4
  config.window = 2

  # 先頭・末尾に表示するページ数（外側ウィンドウ、デフォルト: 0）
  # 例: outer_window = 1 なら、先頭の1ページと末尾の1ページを常に表示
  config.outer_window = 1

  # 先頭側の外側ウィンドウ（デフォルト: 0）
  # 0 のときは outer_window の値が使われる
  # config.left = 0

  # 末尾側の外側ウィンドウ（デフォルト: 0）
  # 0 のときは outer_window の値が使われる
  # config.right = 0

  # ページ指定のスコープメソッド名（デフォルト: :page）
  # 例: Model.page(2) の `page` の部分
  # config.page_method_name = :page

  # ページ番号を渡すパラメータ名（デフォルト: :page）
  # 例: /articles?page=2 の `page` の部分
  # config.param_name = :page

  # 表示できる最大ページ数（デフォルト: nil = 無制限）
  # config.max_pages = nil

  # 1ページ目のURLにも page パラメータを付けるか（デフォルト: false）
  # false なら /articles、true なら /articles?page=1
  # config.params_on_first_page = false
end

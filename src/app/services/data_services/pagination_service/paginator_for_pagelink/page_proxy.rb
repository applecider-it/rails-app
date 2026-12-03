# ページ番号をラップし、判定用メソッドを提供する
# 
# DataServices::PaginationService::PaginatorForPagelink専用クラス
class DataServices::PaginationService::PaginatorForPagelink::PageProxy
  def initialize(options, page, last)
    @page = page
    @current_page = options[:current_page]
    @total_pages = options[:total_pages]
    @left = options[:left]
    @right = options[:right]
    @window = options[:window]
    @was_truncated = last == :gap
  end

  # ページ番号
  def number
    @page
  end

  # 現在のページか
  def current?
    @page == @current_page
  end

  # 現在ページの前のページか
  def prev?
    @page == @current_page - 1
  end

  # 現在ページの次のページか
  def next?
    @page == @current_page + 1
  end

  # 現在ページとの関係
  def rel
    if next?
      'next'
    elsif prev?
      'prev'
    end
  end

  # 左外側ウィンドウ内か
  def left_outer?
    @page <= @left
  end

  # 右外側ウィンドウ内か
  def right_outer?
    @total_pages - @page < @right
  end

  # 内側ウィンドウ内か
  def inside_window?
    (@current_page - @page).abs <= @window
  end

  # 孤立したgapになるか（gapよりページ番号を出したほうが短い場合）
  def single_gap?
    ((@page == @current_page - @window - 1) && (@page == @left + 1)) ||
      ((@page == @current_page + @window + 1) && (@page == @total_pages - @right))
  end

  # 直前に出力したタグがgapだったか
  def was_truncated?
    @was_truncated
  end

  # リンクタグを表示するか
  def display_tag?
    left_outer? || right_outer? || inside_window? || single_gap?
  end

  def to_i
    number
  end
end

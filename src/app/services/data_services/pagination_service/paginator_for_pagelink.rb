# Kaminari::Helpers::Paginator に相当するページリンク生成専用のクラス
#
# Kaminari::Helpers::Paginator には依存せず、同じ構造を自前で持つ。
#
# scope:    Kaminariでページング済みのリレーション
# options:  window / inner_window / outer_window / left / right
#           （省略時は Kaminari.config の値を使用）
class DataServices::PaginationService::PaginatorForPagelink
  def initialize(current_page:, total_pages:, window: nil,
                  outer_window: Kaminari.config.outer_window,
                  left: Kaminari.config.left,
                  right: Kaminari.config.right,
                  inner_window: Kaminari.config.window,
                  **)
    @last = nil
    @window_options = {
      window: window || inner_window,
      left: left.zero? ? outer_window : left,
      right: right.zero? ? outer_window : right,
      current_page: current_page,
      total_pages: total_pages
    }
  end

  # 関連するページをPageProxyとして列挙する
  def each_page
    relevant_pages.each do |page|
      yield PageProxy.new(@window_options, page, @last)
    end
  end

  # 直前に出力したタグを記録する（was_truncated? の判定に使われる）
  def page_tag(_page)
    @last = :page
  end

  def gap_tag
    @last = :gap
  end

  # 表示の判断対象になるページ番号の配列を返す
  #
  # 全ページではなく、ページネーションの表示に関係しそうなページだけを対象にする。
  # 対象は次の3つの和集合（重複は除く）で、1未満・total_pages超過は除外して昇順に並べる。
  #
  # * 左外側ウィンドウ + 1ページ（gap表示の判定用）
  # * 現在ページの内側ウィンドウ + 左右1ページずつ（gap表示の判定用）
  # * 右外側ウィンドウ + 1ページ（gap表示の判定用）
  #
  # 「+ 1」のページは、リンクとして出すか gap にするかを display_tag? で判定するために含めている。
  # 例: total_pages: 20, current_page: 10, window: 2, left: 1, right: 1 の場合
  #   => [1, 2, 7, 8, 9, 10, 11, 12, 13, 19, 20]
  private def relevant_pages
    options = @window_options

    left_window_plus_one = [ *1..(options[:left] + 1) ]
    right_window_plus_one = [ *(options[:total_pages] - options[:right])..options[:total_pages] ]
    inside_window_plus_each_sides = [ *(options[:current_page] - options[:window] - 1)..(options[:current_page] + options[:window] + 1) ]

    (left_window_plus_one | inside_window_plus_each_sides | right_window_plus_one)  # 3つの配列を1つにまとめつつ、重複を取り除く
      .sort # 昇順に並べ替える
      .reject { |x| (x < 1) || (x > options[:total_pages]) }  # 「1未満」か「total_pages より大きい数字」を取り除く
  end
end

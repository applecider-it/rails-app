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
      total_pages: total_pages,
    }
  end

  # 関連するページをPageProxyとして列挙する
  # 全ページではなく、パジネーターの表示に関係しそうなページだけを列挙する。
  # 関連ページ:
  # * 左外側ウィンドウ + gap表示用に1つ
  # * 内側ウィンドウ + gap表示用に左右1つずつ
  # * 右外側ウィンドウ + gap表示用に1つ
  def each_page
    relevant_pages(@window_options).each do |page|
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

  private

  def relevant_pages(options)
    left_window_plus_one = [*1..options[:left] + 1]
    right_window_plus_one = [*options[:total_pages] - options[:right]..options[:total_pages]]
    inside_window_plus_each_sides = [*options[:current_page] - options[:window] - 1..options[:current_page] + options[:window] + 1]

    (left_window_plus_one | inside_window_plus_each_sides | right_window_plus_one)
      .sort
      .reject { |x| (x < 1) || (x > options[:total_pages]) }
  end
end
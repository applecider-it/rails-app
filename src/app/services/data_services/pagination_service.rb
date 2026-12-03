# frozen_string_literal: true

# kaminari関連管理
#
# 参考（構造の元）
# gems/kaminari-core-*/lib/kaminari/helpers/paginator.rb
class DataServices::PaginationService
  # ページネーターからページリンクデータ生成
  # 
  # ページリンクの処理がカオスなため、変な処理になっている。
  # 具体的には、描画部分でデータ生成のようなことをしている。
  # ライブラリーは、内部的に*_tagで使うクラスを保存し、was_truncated?で、それに合わせた処理があるため、
  # 空でも*_tagの実行が必要なので注意。
  def self.make_pages(paginator)
    pages = []

    paginator.each_page do |page|
      if page.display_tag?
        paginator.page_tag(page)
        pages << {
          type: :page,
          page: page.to_i,
          current: page.current?,
          rel: page.rel,
        }
      elsif !page.was_truncated?
        paginator.gap_tag
        pages << { type: :gap }
      end
    end

    pages
  end

  # ページネーションのメタ情報
  def self.pagination_meta(collection, **options)
    {
      current_page: collection.current_page,
      next_page: collection.next_page,
      prev_page: collection.prev_page,
      total_pages: collection.total_pages,
      total_count: collection.total_count,
      per_page: collection.limit_value,
      is_out_of_range: collection.out_of_range?,
      is_first_page: collection.first_page?,
      is_last_page: collection.last_page?,
      pages: get_pages(collection, **options),
    }
  end

  # ページリンクを生成
  # 
  # 変な構造になっている理由は、ライブラリーと同じ構造を再現してるから
  def self.get_pages(scope, **options)
    paginator = PaginatorForPagelink.new(
      current_page: scope.current_page,
      total_pages: scope.total_pages,
      **options
    )

    pages = []

    paginator.each_page do |page|
      if page.display_tag?
        paginator.page_tag
        pages << {
          type: :page,
          page: page.to_i,
          current: page.current?,
          rel: page.rel,
        }
      elsif !page.was_truncated?
        paginator.gap_tag
        pages << { type: :gap }
      end
    end

    pages
  end
  private_class_method :get_pages
end
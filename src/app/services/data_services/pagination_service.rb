# frozen_string_literal: true

# kaminari関連管理
#
# 参考
# gems/kaminari-core-*/lib/kaminari/helpers/paginator.rb
class DataServices::PaginationService
  # ページネーターからページリンクデータ生成
  #
  # ページリンクの処理がカオスなため、変な処理になっている。
  # 具体的には、描画部分でデータ生成のようなことをしている。
  # ライブラリーは、内部的に*_tagで使うクラスを保存し、was_truncated?で、それに合わせた処理があるため、
  # 空でも*_tagの実行が必要なので注意。
  #
  # paginatorは、ライブラリーの場合でも、ページリンク生成専用クラスの場合でも同じように動く
  def self.make_pages(paginator)
    pages = []

    paginator.each_page do |page|
      if page.display_tag?
        paginator.page_tag(page)
        pages << {
          type: :page,
          page: page.to_i,
          current: page.current?,
          rel: page.rel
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
    collection_meta(collection).merge(
      pages: get_pages(collection, **options)
    )
  end

  # ライブラリーを使い、ページネーションのメタ情報
  #
  # templateには、コントローラーから、view_contextを渡す
  #
  # pagination_metaが動作しなくなった場合でも、こちらなら多分動くと思う。
  def self.pagination_meta_by_lib(collection, template, **options)
    collection_meta(collection).merge(
      pages: get_pages_by_lib(collection, template, **options)
    )
  end

  # collection（Kaminariでページング済みのリレーション）から取得できる情報
  def self.collection_meta(collection)
    {
      current_page: collection.current_page,
      next_page: collection.next_page,
      prev_page: collection.prev_page,
      total_pages: collection.total_pages,
      total_count: collection.total_count,
      per_page: collection.limit_value,
      is_out_of_range: collection.out_of_range?,
      is_first_page: collection.first_page?,
      is_last_page: collection.last_page?
    }
  end
  private_class_method :collection_meta

  # ページリンクを生成
  #
  # 変な構造になっている理由は、ライブラリーと同じ構造を再現してるから
  #
  # scope:    Kaminariでページング済みのリレーション
  # options:  window / inner_window / outer_window / left / right
  #           （省略時は Kaminari.config の値を使用）
  def self.get_pages(scope, **options)
    paginator = PaginatorForPagelink.new(
      current_page: scope.current_page,
      total_pages: scope.total_pages,
      **options
    )

    make_pages(paginator)
  end
  private_class_method :get_pages

  # ライブラリーを使い、ページリンクを生成
  # 
  # scope, optionsはget_pagesと同じ
  def self.get_pages_by_lib(scope, template, **options)
    paginator = Kaminari::Helpers::Paginator.new(
      template,
      current_page: scope.current_page,
      total_pages: scope.total_pages,
      per_page: scope.limit_value,
      remote: false,
      **options
    )

    make_pages(paginator)
  end
  private_class_method :get_pages_by_lib
end

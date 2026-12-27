# frozen_string_literal: true

# 開発者向けページのDB情報取得
class DevelopmentServices::DatabaseInfoService
  # 表示するレコード上限
  private def row_limit = 10

  # DBごと情報を返す
  def databases_info
    {
      databases: databases,
      row_limit: row_limit
    }
  end

  # アクティブレコード一覧
  private def records
    {
      "ActiveRecord::Base" => ActiveRecord::Base,
      "SolidCache::Record" => SolidCache::Record,
      "SolidQueue::Record" => SolidQueue::Record,
      "SolidCable::Record" => SolidCable::Record
    }
  end

  # DBごとのテーブル情報を返す
  def databases
    records.map do |label, record|
      conn = record.connection

      tables = conn.tables.sort.map { |table_name| build_table(conn, table_name) }

      { label: label, name: conn.current_database, tables: tables }
    end
  end

  # テーブル情報生成
  private def build_table(conn, table_name)
    columns = conn.columns(table_name)

    { name: table_name, columns: columns, rows: fetch_rows(conn, table_name, columns) }
  end

  # 新しい順に取得し、表示用の値に変換する
  private def fetch_rows(conn, table_name, columns)
    # id という名前のカラムがあれば id の降順で並べる
    order = columns.any? { |c| c.name == "id" } ? "ORDER BY id DESC" : ""

    sql = "SELECT * FROM #{conn.quote_table_name(table_name)} #{order} LIMIT #{row_limit}"

    conn.select_all(sql).map { |row| format_row(row, columns) }
  end

  # 行を正規化
  private def format_row(row, columns)
    # 機密っぽい名前のカラムを [FILTERED] に置き換える
    safe_row = masker.filter(row)

    columns.map do |column|
      value = safe_row[column.name]

      # バイナリデータは文字列に
      column.type == :binary && !value.nil? ? "（バイナリ）" : value
    end
  end

  # マスク処理オブジェクト
  private def masker
    @masker ||= ActiveSupport::ParameterFilter.new(
      Rails.application.config.filter_parameters + [ :uid ]
    )
  end
end

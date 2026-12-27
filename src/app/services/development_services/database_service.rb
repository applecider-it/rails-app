# frozen_string_literal: true

# 開発者向けページのDB情報取得
class DevelopmentServices::DatabaseService
  ROW_LIMIT = 10

  Database = Data.define(:label, :name, :tables)
  Table = Data.define(:name, :columns, :rows)

  # DBごとのテーブル情報を返す
  def databases
    records.map do |label, record|
      conn = record.connection
      tables = conn.tables.sort.map { |table_name| build_table(conn, table_name) }

      Database.new(label: label, name: conn.current_database, tables: tables)
    end
  end

  # 管理者作成
  #
  # 無料版のrenderで必要なためある処理
  # 本番に残さないように注意
  def create_admin
    unless AdminUser.exists?(email_address: "admin@example.com")
      AdminUser.create!(
        name: "admin",
        email_address: "admin@example.com",
        superuser: true,
        password: "adminadmin",
        password_confirmation: "adminadmin"
      )
    end
  end

  # すべてのユーザーを確認済みにする
  #
  # 無料版のrenderで必要なためある処理
  # 本番に残さないように注意
  def confirm_all_users
    User.all.each do |user|
      user.confirm
      user.save!
    end
  end

  private

  def records
    {
      "primary" => ActiveRecord::Base,
      "cache" => SolidCache::Record,
      "queue" => SolidQueue::Record,
      "cable" => SolidCable::Record
    }
  end

  def build_table(conn, table_name)
    columns = conn.columns(table_name)

    Table.new(name: table_name, columns: columns, rows: fetch_rows(conn, table_name, columns))
  end

  # 新しい順に取得し、表示用の値に変換する
  def fetch_rows(conn, table_name, columns)
    order = columns.any? { |c| c.name == "id" } ? "ORDER BY id DESC" : ""
    sql = "SELECT * FROM #{conn.quote_table_name(table_name)} #{order} LIMIT #{ROW_LIMIT}"

    conn.select_all(sql).map { |row| format_row(row, columns) }
  end

  def format_row(row, columns)
    safe_row = masker.filter(row)

    columns.map do |column|
      value = safe_row[column.name]
      column.type == :binary && !value.nil? ? "（バイナリ）" : value
    end
  end

  def masker
    @masker ||= ActiveSupport::ParameterFilter.new(
      Rails.application.config.filter_parameters + [ :uid ]
    )
  end
end

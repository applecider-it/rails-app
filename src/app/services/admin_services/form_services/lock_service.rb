# frozen_string_literal: true

# 管理画面　フォームロック管理
class AdminServices::FormServices::LockService
  private def cache_key = "AdminServices::FormServices::LockService:#{@key}"

  def initialize(admin_user, key)
    @admin_user = admin_user
    @key = key
  end

  # ロック
  def lock
    Rails.logger.info "lock: #{@admin_user.id}, #{@key}"

    data = get_cache
    if data
      # キャッシュがある場合

      # ユーザーが同じ場合は日時更新
      set_cache if data["id"] == @admin_user.id
    else
      # キャッシュがない場合

      set_cache
    end

    {
      data: data
    }
  end

  # アンロック
  def unlock
    Rails.logger.info "unlock: #{@admin_user.id}, #{@key}"

    data = get_cache
    if data
      # キャッシュがある場合

      # ユーザーが同じ場合だけ削除
      Rails.cache.delete(cache_key) if data["id"] == @admin_user.id
    end

    {
      status: true
    }
  end

  # キャッシュ書き込み
  private def set_cache
    data = {
      time: Time.current.iso8601,
      id: @admin_user.id,
      name: @admin_user.name
    }
    Rails.cache.write(cache_key, data.to_json, expires_in: 120.minute)
  end

  # キャッシュ取得
  private def get_cache
    json = Rails.cache.read(cache_key)
    return nil unless json

    data = JSON.parse(json)
    data["time"] = Time.zone.iso8601(data["time"])
    Rails.logger.info "lock:get: #{data.inspect}"
    data
  end
end

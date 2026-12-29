# frozen_string_literal: true

# 管理画面　フォームロック管理
class AdminServices::FormServices::LockService
  private def cache_key(key) = "AdminServices::FormServices::LockService:#{key}"

  # ロック
  def lock(admin_user, key)
    Rails.logger.info "lock: #{admin_user.id}, #{key}"

    json = Rails.cache.read(cache_key(key))
    exists = false
    data = nil
    if json
      exists = true
      data = JSON.parse(json)
      data["time"] = Time.zone.iso8601(data["time"])
      Rails.logger.info "lock:data: #{data.inspect}"
    else
      data = {
        time: Time.current.iso8601,
        id: admin_user.id,
        name: admin_user.name
      }
      Rails.cache.write(cache_key(key), data.to_json, expires_in: 30.minute)
    end

    {
      exists: exists,
      data: data
    }
  end

  # アンロック
  def unlock(admin_user, key)
    Rails.logger.info "unlock: #{admin_user.id}, #{key}"
    Rails.cache.delete(cache_key(key))

    {
      status: true
    }
  end
end

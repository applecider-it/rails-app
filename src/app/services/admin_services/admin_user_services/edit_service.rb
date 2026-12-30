# frozen_string_literal: true

# 管理画面　管理者登録関連管理クラス
class AdminServices::AdminUserServices::EditService
  # 更新処理を上書き
  #
  # パスワードがなくても更新できるようにしている
  def update_params(params)
    if params[:password].blank? && params[:password_confirmation].blank?
      # パスワードが完全に空の時

      # 更新対象からパスワード関連を除外して、パスワードのバリデーションが動かないようにしている
      params.delete(:password)
      params.delete(:password_confirmation)
    end
  end

  # 更新時のバリデーションを追加
  #
  # valid? が実行時に errors をいったん全部消すので後に追加する必要がある
  def additional_update_validation(current_admin_user, admin_user)
    # ログイン中のユーザーのスーパーユーザーの無効化をできなくする
    if current_admin_user.id == admin_user.id &&
      if admin_user.will_save_change_to_superuser?(from: true, to: false)
        admin_user.errors.add(:superuser, :loginuser_deactivation)
      end
    end
  end

  # 削除バリデーション
  def destroy_validation(current_admin_user, admin_user)
    return I18n.t("app.errors.cannot_delete_current_admin_user") if admin_user == current_admin_user

    nil
  end
end

class AdminUserDeviseMailer < Devise::Mailer
  layout "mailer"
  def headers_for(action, opts)
    super.merge!(template_path: "admin/auth_admin_users/mailer")
  end
end

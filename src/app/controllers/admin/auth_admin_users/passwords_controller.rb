# frozen_string_literal: true

class Admin::AuthAdminUsers::PasswordsController < Devise::PasswordsController
  layout "admin/layouts/application"

  # GET /resource/password/new
  def new
    # メソッドを無効化
    head :not_found
  end

  # POST /resource/password
  def create
    # メソッドを無効化
    head :not_found
  end

  # GET /resource/password/edit?reset_password_token=abcdef
  # def edit
  #   super
  # end

  # PUT /resource/password
  # def update
  #   super
  # end

  # protected

  # def after_resetting_password_path_for(resource)
  #   super(resource)
  # end

  # The path used after sending reset password instructions
  # def after_sending_reset_password_instructions_path_for(resource_name)
  #   super(resource_name)
  # end
end

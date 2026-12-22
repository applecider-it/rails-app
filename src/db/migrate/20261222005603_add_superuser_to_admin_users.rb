class AddSuperuserToAdminUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :admin_users, :superuser, :boolean, null: false, default: false
  end
end

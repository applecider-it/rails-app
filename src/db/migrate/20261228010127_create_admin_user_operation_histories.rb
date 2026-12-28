class CreateAdminUserOperationHistories < ActiveRecord::Migration[8.1]
  def change
    create_table :admin_user_operation_histories do |t|
      t.references :admin_user, null: false, foreign_key: true
      t.string :operation_type
      t.string :ip_address
      t.text :user_agent

      t.timestamps
    end
  end
end

class CreateAdminUserComments < ActiveRecord::Migration[8.1]
  def change
    create_table :admin_user_comments do |t|
      t.references :admin_user, null: false, foreign_key: true
      t.string :target_id, index: true
      t.text :content

      t.datetime :discarded_at, index: true

      t.timestamps
    end
  end
end

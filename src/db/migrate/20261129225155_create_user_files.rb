class CreateUserFiles < ActiveRecord::Migration[8.1]
  def change
    create_table :user_files do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title
      t.text :description

      t.timestamps
    end
  end
end

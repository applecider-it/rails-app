class AddActiveToPosts < ActiveRecord::Migration[8.1]
  def change
    add_column :posts, :active, :boolean, default: false, null: false
    add_column :posts, :published_at, :datetime

    add_index :posts, :active
    add_index :posts, :published_at
  end
end

class CreateStoredFiles < ActiveRecord::Migration[8.1]
  def change
    create_table :stored_files do |t|
      t.string :title
      t.text :description

      t.timestamps
    end
  end
end

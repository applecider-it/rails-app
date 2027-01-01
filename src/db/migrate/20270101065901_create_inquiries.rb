class CreateInquiries < ActiveRecord::Migration[8.1]
  def change
    create_table :inquiries do |t|
      t.references :user, null: true, foreign_key: true
      t.string :name
      t.string :email_address
      t.text :content
      t.integer :status, null: false, default: 1, index: true

      t.datetime :discarded_at, index: true

      t.timestamps
    end
  end
end

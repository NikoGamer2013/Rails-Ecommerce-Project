class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string :title
      t.decimal :price
      t.string :platform
      t.string :condition
      t.integer :stock
      t.text :description
      t.string :category
      t.string :image_url

      t.timestamps
    end
  end
end

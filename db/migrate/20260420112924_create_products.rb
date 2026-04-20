class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :title
      t.text :description
      t.decimal :price
      t.integer :stock
      t.string :condition
      t.string :location
      t.string :category

      t.timestamps
    end
  end
end

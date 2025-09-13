# frozen_string_literal: true

class CreateItems < ActiveRecord::Migration[7.1]
  def change
    create_table :items do |t|
      t.references :category, null: false
      t.references :brand, null: false
      t.string :name, null: false
      t.integer :sale_type, default: 0
      t.text :description
      t.integer :available_stock, default: 0
      t.decimal :unit_price, precision: 10, scale: 2, default: 0
      t.string :price_unit, default: 'kg'
      t.timestamps
    end
  end
end

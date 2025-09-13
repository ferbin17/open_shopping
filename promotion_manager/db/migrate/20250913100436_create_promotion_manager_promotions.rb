# frozen_string_literal: true

class CreatePromotionManagerPromotions < ActiveRecord::Migration[7.1]
  def change
    create_table :promotion_manager_promotions do |t|
      t.references :promotable, polymorphic: true, null: false

      t.string :type, null: false

      t.datetime :start_time, null: false
      t.datetime :end_time

      t.decimal :flat_fee_amount, precision: 10, scale: 2

      t.decimal :percentage_amount, precision: 5, scale: 2

      t.integer :buy_quantity
      t.integer :get_quantity
      t.decimal :get_discount_percentage, precision: 5, scale: 2

      t.decimal :weight_threshold, precision: 10, scale: 2
      t.decimal :weight_discount_percentage, precision: 5, scale: 2

      t.timestamps
    end

    add_index :promotion_manager_promotions, %i[promotable_type promotable_id]
  end
end

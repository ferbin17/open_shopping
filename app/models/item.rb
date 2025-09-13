# frozen_string_literal: true

class Item < ApplicationRecord
  default_scope { order(name: :asc) }

  belongs_to :brand
  belongs_to :category

  has_one_attached :picture

  enum :sale_type, { quantity: 0, weight: 1 }

  validates :name, :sale_type, :unit_price, presence: true
  validates :sale_type, inclusion: { in: sale_types.keys }, if: :sale_type
  validates :unit_price, numericality: { greater_than: 0 }, if: :unit_price
  validates :available_stock, numericality: { greater_than_or_equal_to: 0 }, if: :available_stock
  validates :price_unit, presence: true, if: :weight?

  delegate :name, to: :brand, prefix: true
  delegate :name, to: :category, prefix: true

  def adjust_stock(adjust_quantity)
    if adjust_quantity.zero?
      errors.add(:available_stock, '0 or negative values are not allowed for stock adjustment')
      return false
    end

    update(available_stock: available_stock + adjust_quantity)
  end

  def total_price(quantity)
    unit_price * quantity
  end

  def total_discount(quantity)
    0.0 * quantity
  end

  def cart_price(quantity)
    (unit_price * quantity) - total_discount(quantity)
  end

  def unit_price_text
    [unit_price, price_unit_text].join('/')
  end

  def available?
    available_stock > 1
  end

  private

  def price_unit_text
    quantity? ? 'piece' : price_unit
  end
end

# frozen_string_literal: true

module PromotionManager
  module Promotions
    class BuyXGetYDiscount < Promotion
      def apply(item, quantity)
        buy_qty = buy_quantity.to_i
        get_qty = get_quantity.to_i
        discount_percent = get_discount_percentage.to_f == 0.0 ? 100 : get_discount_percentage.to_f
        return 0.0 if buy_qty <= 0 || get_qty <= 0 || discount_percent <= 0

        sets = quantity / (buy_qty + get_qty)
        discounted_items = sets * get_qty
        discounted_items = [discounted_items, quantity].min

        (discounted_items * item.unit_price) / quantity.to_f
      end
    end
  end
end

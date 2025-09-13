# frozen_string_literal: true

module PromotionManager
  module Promotions
    class PercentageDiscount < Promotion
      def apply(item, _)
        item.unit_price * (percentage_amount / 100.0)
      end
    end
  end
end

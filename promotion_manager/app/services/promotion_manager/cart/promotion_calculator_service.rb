# frozen_string_literal: true

module PromotionManager
  module Cart
    class PromotionCalculatorService
      attr_reader :item, :quantity, :applicable_promotions

      def initialize(item, quantity, applicable_promotions)
        @item = item
        @quantity = quantity
        @applicable_promotions = applicable_promotions.where(promotable: item)
      end

      def calculate_discounted_price
        discounts = calculate_discounted_prices

        discounts.max
      end

      private

      def calculate_discounted_prices
        applicable_promotions.map { |promotion| promotion.apply(item, quantity) }
      end
    end
  end
end

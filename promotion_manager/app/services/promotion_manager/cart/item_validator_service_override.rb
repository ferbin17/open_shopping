# frozen_string_literal: true

module PromotionManager
  module Cart
    module ItemValidatorServiceOverride
      def call
        super

        apply_promotions

        self
      end

      private

      def apply_promotions
        items.map! do |item|
          discount_calculator = PromotionManager::Cart::PromotionCalculatorService.new(item, cart[item.id],
                                                                                       applicable_promotions)
          item.discount = discount_calculator.calculate_discounted_price

          item
        end
      end

      def apply_promotion(item, _discount)
        item
      end

      def applicable_promotions
        applicable_promotions ||= PromotionManager::Promotion.where('start_time <= ?', Date.today.end_of_day)
                                                             .where('end_time IS NULL OR end_time >= ?', Date.today.beginning_of_day)
      end
    end
  end
end

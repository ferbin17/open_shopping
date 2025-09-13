# frozen_string_literal: true

module PromotionManager
  module Promotions
    class WeightThresholdDiscount < Promotion
      def apply(item, weight)
        return 0.0 if weight.nil? || weight_threshold.nil? || weight_discount_percentage.nil?

        return item.unit_price * (discount_percent / 100.0) if weight >= weight_threshold.to_f

        0.0
      end
    end
  end
end

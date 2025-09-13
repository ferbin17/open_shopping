# frozen_string_literal: true

module PromotionManager
  module Promotions
    class FlatFeeDiscount < Promotion
      def apply(_, _)
        flat_fee_amount
      end
    end
  end
end

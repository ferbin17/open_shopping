# frozen_string_literal: true

module PromotionManager
  module PromotionsHelper
    def promotion_type_options
      @promotion_type_options ||= ['Flat Fee Discount', 'Percentage Discount',
                                   'Buy X Get Y Discount', 'Weight Threshold Discount'].map do |type|
        [type, "PromotionManager::Promotions::#{type.delete(' ')}"]
      end
    end
  end
end

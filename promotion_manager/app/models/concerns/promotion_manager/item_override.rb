# frozen_string_literal: true

module PromotionManager
  module ItemOverride
    extend ActiveSupport::Concern

    included do
      has_many :promotions, as: :promotable, class_name: 'PromotionManager::Promotion', dependent: :destroy
    end

    attr_accessor :discount

    def total_discount(quantity)
      discount.to_f * quantity
    end
  end
end

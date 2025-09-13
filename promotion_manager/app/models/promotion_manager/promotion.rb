# frozen_string_literal: true

module PromotionManager
  class Promotion < ApplicationRecord
    belongs_to :promotable, polymorphic: true, optional: true # item or category

    validates :start_time, presence: true
  end
end

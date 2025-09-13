# frozen_string_literal: true

module PromotionManager
  class ApplicationRecord < ActiveRecord::Base
    self.abstract_class = true
  end
end

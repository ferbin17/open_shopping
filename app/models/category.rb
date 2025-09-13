# frozen_string_literal: true

class Category < ApplicationRecord
  default_scope { order(name: :asc) }

  has_one_attached :picture
  has_many :items

  validates :name, presence: true

  scope :with_items_count, lambda {
    left_joins(:items).select('categories.*, count(items.id) as items_count').group('categories.id')
  }
end

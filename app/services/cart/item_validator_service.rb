# frozen_string_literal: true

module Cart
  class ItemValidatorService
    include Callable

    attr_reader :cart, :items

    def initialize(cart)
      @cart = cart
      @items = Item.where(id: cart.keys).to_a
    end

    def call
      validate_items

      self
    end

    def valid?
      validate_items.all? { |_item, status| status }
    end

    def message
      return unless valid?

      'Item added to cart'
    end

    def error
      return if valid?

      item = validate_items.find { |_item, status| !status }&.first
      "#{item.name}'s quantity exceed available stock"
    end

    private

    def validate_items
      @validate_items ||= items.map { |item| [item, validate_item(item)] }
    end

    def validate_item(item)
      cart[item.id].to_i <= item.available_stock
    end
  end
end

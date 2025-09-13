# frozen_string_literal: true

class CartController < ApplicationController
  before_action :set_cart
  before_action :set_item, only: %i[add_item remove_item]
  around_action :wrap_cart_cache, only: %i[add_item remove_item]

  def index
    validate_cart

    @items = @validator.items
  end

  def add_item
    @cart[item_id] = @cart[item_id].to_i + quantity.to_i

    validate_cart
  end

  def remove_item
    @cart.delete(@item.id)

    validate_cart
    @items = @validator.items
  end

  def remove_all
    @items = Item.where(id: @cart.keys)

    Rails.cache.delete('cart')
  end

  private

  def wrap_cart_cache
    yield

    Rails.cache.write('cart', @cart, expires_in: 1.day) if @validator.valid?
  end

  def set_cart
    @set_cart ||= Rails.cache.read('cart') || Hash.new(0)
  end

  def set_item
    @set_item ||= Item.find(item_id)
  end

  def validate_cart
    @validator = Cart::ItemValidatorService.call(@cart)
  end

  def item_id
    @item_id ||= (params['item_id'].presence || add_item_params[:item_id]).to_i
  end

  def quantity
    @quantity ||= add_item_params[:quantity]
  end

  def add_item_params
    params.require(:cart).permit(:item_id, :quantity)
  end
end

# frozen_string_literal: true

class ItemsController < ApplicationController
  before_action :set_item, only: %i[edit update adjust_stock]
  def index
    @items = Item.includes(:brand, :category)
  end

  def new
    load_form_data

    @item = Item.new
  end

  def create
    @item = Item.create(item_params)

    if @item.valid?
      redirect_to items_path
    else
      load_form_data

      render 'layouts/forms/create_failed', status: :unprocessable_content
    end
  end

  def edit
    load_form_data

    render :new
  end

  def update
    if @item.update(item_update_params)
      redirect_to items_path
    else
      load_form_data

      render 'layouts/forms/create_failed', status: :unprocessable_content
    end
  end

  def adjust_stock
    @item.adjust_stock(adjust_stock_quantity)
  end

  private

  def load_form_data
    @brands = Brand.all
    @categories = Category.all
  end

  def set_item
    @set_item ||= Item.find(params[:id])
  end

  def adjust_stock_quantity
    params.require(:item).permit(:adjust_quantity).fetch(:adjust_quantity, 0)&.to_i
  end

  def item_update_params
    params.require(:item).permit(:name, :brand_id, :category_id, :unit_price, :price_unit, :description, :picture)
  end

  def item_params
    params.require(:item).permit(:name, :brand_id, :category_id, :sale_type, :unit_price, :price_unit,
                                 :available_stock, :description, :picture)
  end
end

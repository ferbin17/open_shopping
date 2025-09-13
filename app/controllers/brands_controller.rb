# frozen_string_literal: true

class BrandsController < ApplicationController
  def index
    @brands = Brand.with_items_count
  end

  def new
    @brand = Brand.new
  end

  def create
    @brand = Brand.create(brand_params)

    if @brand.valid?
      redirect_to brands_path
    else
      render 'layouts/forms/create_failed', status: :unprocessable_content
    end
  end

  def edit
    @brand = Brand.find(params[:id])

    render :new
  end

  def update
    if @brand.update(brand_params)
      redirect_to brands_path
    else
      render 'layouts/forms/create_failed', status: :unprocessable_content
    end
  end

  private

  def brand_params
    params.require(:brand).permit(:name, :picture)
  end
end

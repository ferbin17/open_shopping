# frozen_string_literal: true

class CategoriesController < ApplicationController
  def index
    @categories = Category.with_items_count
  end

  def new
    @category = Category.new
  end

  def create
    @category = Category.create(category_params)

    if @category.valid?
      redirect_to categories_path
    else
      render 'layouts/forms/create_failed', status: :unprocessable_content
    end
  end

  def edit
    @category = Category.find(params[:id])

    render :new
  end

  def update
    if @category.update(category_params)
      redirect_to categories_path
    else
      render 'layouts/forms/create_failed', status: :unprocessable_content
    end
  end

  private

  def category_params
    params.require(:category).permit(:name, :picture)
  end
end

# frozen_string_literal: true

module PromotionManager
  class PromotionsController < ApplicationController
    before_action :set_promotion, only: %i[edit update]

    def index
      @promotions = PromotionManager::Promotion.all
    end

    def new
      load_form_data

      @promotion = PromotionManager::Promotion.new
    end

    def create
      @promotion = PromotionManager::Promotion.new(promotion_params)
      if @promotion.save
        redirect_to promotion_manager.promotions_path, notice: 'Promotion added!'
      else
        load_form_data

        render :new
      end
    end

    def edit
      load_form_data
    end

    def update
      if @promotion.update(promotion_params)
        redirect_to promotion_manager.promotions_path, notice: 'Promotion updated'
      else
        load_form_data

        render :edit
      end
    end

    private

    def set_promotion
      @set_promotion ||= PromotionManager::Promotion.find(params[:id])
    end

    def load_form_data
      @items = Item.all
      @categories = Category.all
    end

    def promotion_params
      params.require(:promotion).permit(:type, :start_time, :end_time, :flat_fee_amount, :percentage_amount,
                                        :buy_quantity, :get_quantity, :get_discount_percentage, :weight_threshold, :weight_discount_percentage,
                                        :promotable_type, :promotable_id)
    end
  end
end

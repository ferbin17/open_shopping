# frozen_string_literal: true

module ItemsHelper
  def available_stock_text_color(available)
    available ? 'green' : 'red'
  end
end

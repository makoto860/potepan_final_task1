# frozen_string_literal: true

module Potepan
  class ProductsController < ApplicationController
    def show
      @product = Spree::Product.find_by(params[:id])
    end
  end
end

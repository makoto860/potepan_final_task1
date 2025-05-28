class Potepan::ProductsController < ApplicationController
  def show
    @product = Spree::Product.find_by(params[:id])
  end
end

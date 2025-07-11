class ProductsController < ApplicationController
  def show
    @product = Spree::Product.find(params[:id])
    @taxonomies = Spree::Taxonomy.find_by(params[:id])
  end
end

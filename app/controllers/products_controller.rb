class ProductsController < ApplicationController
  def show
    @product = Spree::Product.find(params[:id])
    @taxon = @product.taxons.first
    @categories = @taxon.self_and_ancestors.where.not(depth: ROOT_DEPTH)
  end
end

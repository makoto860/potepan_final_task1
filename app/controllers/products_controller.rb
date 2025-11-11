# ProductsController
class ProductsController < ApplicationController
  def show
    @product = Spree::Product.includes(master: [:images]).find(params[:id])
    @related_products = @product.related_products
    @taxon = @product.taxons.first
    @categories = @taxon.self_and_ancestors.where.not(parent_id: nil)
  end
end

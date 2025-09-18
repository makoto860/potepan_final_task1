class ProductsController < ApplicationController
  def show
    #@product = Spree::Product.find(params[:id]).decorate
    @product = ProductDecorator.decorate(Spree::Product.friendly.find(params[:id]))
    @taxon = @product.taxons.first
    @categories = @taxon.self_and_ancestors.where.not(parent_id: nil)
  end
end

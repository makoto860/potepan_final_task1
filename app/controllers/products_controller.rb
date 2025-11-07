class ProductsController < ApplicationController
  RELATED_PRODUCTS_LIMIT = 4

  def show
    @product = Spree::Product.includes(master: [:images]).find(params[:id])
    @related_products = Spree::RelatedProductsFinder
                          .new(@product, limit: RELATED_PRODUCTS_LIMIT)
                          .call
    @taxon = @product.taxons.first
    @categories = @taxon.self_and_ancestors.where.not(parent_id: nil)
  end
end

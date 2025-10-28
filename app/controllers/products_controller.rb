# app/controllers/products_controller.rb
class ProductsController < ApplicationController
  RELATED_PRODUCTS_LIMIT = 4

  def show
    @product = Spree::Product.includes(master: [:images]).find(params[:id])
    @related_products = find_related_products(@product)
    @taxon = @product.taxons.first
    @categories = @taxon.self_and_ancestors.where.not(parent_id: nil)
  end

  private

  # 一緒に見られる商品
  def find_related_products(product)
    taxons = product.taxons.pluck(:id)
    Spree::Product.joins(:taxons)
                  .where(spree_taxons: { id: taxons })
                  .where.not(id: product.id)
                  .limit(RELATED_PRODUCTS_LIMIT)
  end
end

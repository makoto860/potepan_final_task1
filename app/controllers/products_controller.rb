# app/controllers/products_controller.rb
class ProductsController < ApplicationController
  def show
    @product = Spree::Product.includes(master: [:images]).find(params[:id])
    @taxon = @product.taxons.first
    @categories = @taxon.self_and_ancestors.where.not(parent_id: nil)

    @related_products = @product.related_products.includes(master: [:default_price, images: { attachment_attachment: :blob }])
  end
end

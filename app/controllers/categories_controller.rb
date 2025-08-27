class CategoriesController < ApplicationController
  def show
    @taxon = Spree::Taxon.find(params[:id])
    @products = @taxon.all_products.includes(:variant_images, master: :default_price)
    @categories = @taxon.self_and_ancestors.where.not(depth: 0)
  end
end

class CategoriesController < ApplicationController
  def show
    @taxon = Spree::Taxon.find(params[:id])
    @products = @taxon.all_products.includes(:variant_images, master: :default_price).map { |product| ProductDecorator.new(product) }
    @categories = @taxon.self_and_ancestors.where.not(parent_id: nil)
  end
end

class CategoriesController < ApplicationController
  def show
    @taxonomies = Spree::Taxonomy.includes(root: :children).where(name: 'Categories')
    @taxon = Spree::Taxon.find(params[:id])
    @products = @taxon.all_products.includes(:variant_images, master: :default_price)
  end
end

class HomeController < ApplicationController
  def index
    @taxon = Spree::Taxon.find_by(params[:id])
    @product = Spree::Product.find_by(params[:id])
    @taxon = @product.taxons.find_by(params[:product_id])
    @taxonomies = Spree::Taxonomy.includes(:root)
  end
end

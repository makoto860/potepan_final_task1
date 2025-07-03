class CategoriesController < ApplicationController
  def show
    @taxonomies = Spree::Taxonomy.includes(root: :children)
    @taxon = Spree::Taxon.find(params[:id])
    @product = Spree::Product.find(params[:id])
  end
end

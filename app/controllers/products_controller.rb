class ProductsController < ApplicationController
  def show
    @taxonomies = Spree::Taxonomy.includes(root: :children).where(name: 'Categories')
    @product = Spree::Product.find(params[:id])
    @taxon = @product.taxons.find_by(params[:product_id])
  end
end

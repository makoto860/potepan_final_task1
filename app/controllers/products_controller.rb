class ProductsController < ApplicationController
  def show
    @product = Spree::Product.find(params[:id])
    @taxon = @product.taxons.first
    @taxon_parent_name_display = @taxon.parent&.id == 3
  end
end

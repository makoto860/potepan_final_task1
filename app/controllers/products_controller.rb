class ProductsController < ApplicationController
  def show
    @product = Spree::Product.find(params[:id])
    @taxon = @product.taxons.first

    if @taxon.parent&.id == 3
      @taxon_parent_name_display = true
    else
      @taxon_parent_name_display = false
    end
  end
end

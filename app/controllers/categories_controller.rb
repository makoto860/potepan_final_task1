class CategoriesController < ApplicationController
  def show
    @taxon = Spree::Taxon.find(params[:id])
    @products = @taxon.all_products.includes(:variant_images, master: :default_price)

    @taxon_parent_name_display = @taxon.parent&.id == 3
  end
end

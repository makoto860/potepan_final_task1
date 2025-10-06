class CategoriesController < ApplicationController
  def show
    @taxon = Spree::Taxon.find(params[:id])
    @products = @taxon.all_products.joins(master: :images).includes(:variant_images, master: :default_price).distinct
    @products = sort_products_by_custom_order(@products)
    @categories = @taxon.self_and_ancestors.where.not(parent_id: nil)
  end

  private

  def product_sort_order
    [
      'Ruby Polo',
      'Solidus Girly',
      'Solidus Hoodie Zip',
      'Ruby Hoodie',
      'Ruby Hoodie Zip',
      'Solidus T-Shirt'
    ]
  end

  def sort_products_by_custom_order(products)
    order = product_sort_order
    products.sort_by { |product| order.index(product.name) }
  end
end

# app/models/products_decorator.rb
module Spree::ProductDecorator
  RELATED_PRODUCTS_COUNT = 4

  def related_products
    Spree::Product.in_taxons(taxons).where.not(id: id).distinct.limit(RELATED_PRODUCTS_COUNT)
  end
  Spree::Product.prepend self
end

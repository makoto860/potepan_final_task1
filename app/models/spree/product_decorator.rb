# app/models/spree/product_decorator.rb
module Spree
  module ProductDecorator
    RELATED_PRODUCTS_LIMIT = 4

    def related_products(limit: RELATED_PRODUCTS_LIMIT)
      Spree::Product.available
        .includes(master: [:images, :prices])
        .in_taxons(taxons)
        .where.not(id: id)
        .distinct
        .limit(limit)
    end
  end
end

Spree::Product.prepend Spree::ProductDecorator

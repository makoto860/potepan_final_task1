module Spree
  module ProductDecorator
    def related_products
      Spree::Product.
        in_taxons(taxons).
        where.not(id: id).
        distinct
    end
  end
end

Spree::Product.prepend Spree::ProductDecorator

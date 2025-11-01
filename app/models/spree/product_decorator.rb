module Spree
  module ProductDecorator
    def related_products(limit = 4)
      Spree::Product
        .in_taxons(taxons)
        .where.not(id: id)
        .distinct
        .limit(limit)
    end
  end
end

::Spree::Product.prepend(Spree::ProductDecorator)

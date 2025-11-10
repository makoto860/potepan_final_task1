module Spree
  class RelatedProductsFinder
    DEFAULT_LIMIT = 4

    def initialize(product, limit: DEFAULT_LIMIT)
      @product = product
      @limit = limit
    end

    def call
      Spree::Product.available
        .in_taxons(@product.taxons)
        .where.not(id: @product.id)
        .distinct
        .limit(@limit)
    end
  end
end

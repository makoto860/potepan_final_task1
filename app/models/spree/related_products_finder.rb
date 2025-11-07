# app/models/spree/related_products_finder.rb編集しました。
module Spree
  class RelatedProductsFinder
    DEFAULT_LIMIT = 4

    def initialize(product, limit: DEFAULT_LIMIT)
      @product = product
      @limit = limit
    end

    def call
      scope = Spree::Product.available.where.not(id: @product.id)
      scope = scope.in_taxons(@product.taxons)
      scope.distinct.limit(@limit)
    end
  end
end

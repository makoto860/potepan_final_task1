# app/models/spree/product_decorator.rb変更しました。
module Spree
  module ProductDecorator
    def related_products
      Spree::Product.available
        .includes(master: [:images, :prices])
        .in_taxons(taxons)
        .where.not(id: id)
        .distinct
    end
  end
end

Spree::Product.prepend Spree::ProductDecorator

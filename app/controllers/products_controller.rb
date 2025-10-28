class ProductsController < ApplicationController
  RELATED_PRODUCTS_LIMIT = 4

  def show
    @product = Spree::Product.includes(master: [:images]).find(params[:id])
    @related_products = find_related_products(@product)
    @taxon = @product.taxons.first
    @categories = @taxon.self_and_ancestors.where.not(parent_id: nil)
  end

  private

  # 見ている関連商品が属するカテゴリ（Taxon）に属している、自分以外の商品を最大4件まで取得して表示する。
  def find_related_products(product)
    taxon_ids = product.taxons.pluck(:id)

    Spree::Product.
      joins(:taxons).
      where(spree_taxons: { id: taxon_ids }).
      where.not(id: product.id).
      distinct.
      limit(RELATED_PRODUCTS_LIMIT)
  end
end

class ProductsController < ApplicationController
  def show
    # 画像がなくても商品は取得
    @product = Spree::Product.includes(master: [:images]).find(params[:id])
    @taxon = @product.taxons.first
    @categories = @taxon.self_and_ancestors.where.not(parent_id: nil)
  end
end

class ProductsController < ApplicationController
  def show
    # 画像が1枚以上ある商品だけを、ID指定で取得する
    @product = Spree::Product.joins(variants_including_master: :images).find(params[:id])
    @taxon = @product.taxons.first
    @categories = @taxon.self_and_ancestors.where.not(parent_id: nil)
  end
end

class CategoriesController < ApplicationController
  def show
    @taxon = Spree::Taxon.find(params[:id])
    @categories = @taxon.self_and_ancestors.where.not(parent_id: nil)
    # 画像がなくても商品は取得
    @products = @taxon.all_products.includes(:variant_images, master: [:default_price, :images])
  end
end

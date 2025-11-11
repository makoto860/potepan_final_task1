# spec/models/spree/product_spec.rb
require 'rails_helper'

RSpec.describe Spree::Product, type: :model do
  describe 'Class RelatedProducts' do
    let!(:taxon) { create(:taxon) }
    let!(:product) { create(:product, taxons: [taxon]) }
    let!(:related_products) { create_list(:product, 5, taxons: [taxon]) }
    let!(:unrelated_product) { create(:product) }

    it 'view一緒に見られる商品の場所で関連商品が最大4件まで含まれるテスト' do
      result = product.related_products
      expect(result.size).to eq(4)
    end

    it 'view一緒に見られる商品の場所で関連商品が重複せずに商品が含まれるテスト' do
      result = product.related_products
      expect(result.uniq.size).to eq(result.size)
    end
  end
end
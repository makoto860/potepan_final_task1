# spec/models/spree/product_spec.rb
require 'rails_helper'

RSpec.describe Spree::Product, type: :model do
  describe 'Class RelatedProducts' do
    let(:taxon1) { create(:taxon) }
    let(:taxon2) { create(:taxon) }
    let(:product) { create(:product, taxons: [taxon1, taxon2]) }
    let!(:related_products) { create_list(:product, 2, taxons: [taxon1, taxon2]) }

    it '関連商品が重複しないテスト' do
      expect(product.related_products).to eq related_products
    end

    it '一緒に見られている商品の場所で現在の商品が関連商品に表示されないテスト' do
      expect(product.related_products).not_to include(product.name)
    end
  end
end

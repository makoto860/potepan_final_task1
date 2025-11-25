# spec/requests/spree/product_spec.rb
require 'rails_helper'

RSpec.describe Spree::Product, type: :model do
  describe 'Class RelatedProducts' do
    let(:taxon1) { create(:taxon) }
    let(:taxon2) { create(:taxon) }
    let(:product) { create(:product, taxons: [taxon1, taxon2]) }
    let(:related_products) { create_list(:product, 2, taxons: [taxon1, taxon2]) }
    let(:unrelated_product) { create(:product) }

    it '関連商品に関連する商品が含まれていること' do
      expect(product.related_products).to include(*related_products)
    end

    it '関連しない商品が含まれないこと' do
      expect(product.related_products).not_to include(unrelated_product)
    end

    it '関連商品が重複しないこと' do
      expect(product.related_products).to eq related_products
    end

    it '現在の商品が関連商品に含まれないこと' do
      expect(product.related_products).not_to include(product.name)
    end
  end
end

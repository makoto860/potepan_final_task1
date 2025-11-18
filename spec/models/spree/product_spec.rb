# spec/models/spree/product_spec.rb
require 'rails_helper'

RSpec.describe Spree::Product, type: :model do
  describe 'Class RelatedProducts' do
    let(:taxon1) { create(:taxon) }
    let(:taxon2) { create(:taxon) }
    let!(:product) { create(:product, taxons: [taxon1, taxon2]) }
    let!(:expected_related_products) do
      create(:product, taxons: [taxon1, taxon2])
    end

    it '関連商品が1つのtaxonカテゴリにしか属していないとき関連商品が重複しないテスト' do
      product = create(:product, taxons: [taxon1])
      related1 = create(:product, taxons: [taxon1])
      related2 = create(:product, taxons: [taxon1])
      expect(product.related_products).to eq(product.related_products.uniq)
    end

    it '同じ商品が複数カテゴリに属しているときに、同じ商品が重複せず正しく返ってくるテスト' do
      expect(product.related_products).to match_array([expected_related_products])
      expect(product.related_products.count).to eq(1)
    end
    # 元 expect(product.related_products).to match_array(expected_related_products)

    it '同じ商品が複数カテゴリに属しているときに、関連商品に重複がないことだけをテスト' do
      expect(product.related_products.map(&:id).size).to eq(product.related_products.map(&:id).uniq.size)
    end

    it '一緒に見られている商品の場所で現在の商品が関連商品に表示されないテスト' do
      expect(product.related_products).not_to include(product.name)
    end
  end
end

require 'rails_helper'

RSpec.describe Spree::Product, type: :model do
  describe 'Class RelatedProducts' do
    let(:parent_taxon) { create(:taxon) }
    let(:child_taxon) { create(:taxon, name: 'child', parent: parent_taxon) }
    let!(:product) { create(:product, taxons: [child_taxon]) }
    let!(:other_products) do
      create_list(:product, 5).each do |p|
        p.taxons << child_taxon
        p.taxons << parent_taxon
      end
    end

    it '同じ商品が複数カテゴリに属しているときに、同じ商品が重複せず返ってくるテスト' do
      related = product.related_products
      # すべてのother_productsが返る。複数カテゴリで関連商品が重複しない
      expect(related).to match_array(other_products)
    end

    it '同じ商品が複数カテゴリに属しているときに、同じ商品が重複しないことだけのテスト' do
      related = product.related_products
      expect(related.count).to eq(related.uniq.count)
    end

    it '関連商品が1つのtaxonカテゴリにしか属していないとき関連商品が重複しないテスト' do
      result = product.related_products
      expected_ids = other_products.map(&:id)
      expect(result.map(&:id).uniq).to match_array(expected_ids)
    end

    it '一緒に見られている商品の場所で現在の商品が関連商品として含まれないテスト' do
      related = product.related_products
      expect(related).not_to include(product.name)
    end

  end
end
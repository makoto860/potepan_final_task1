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

# 変数を参照しない
    it '同じ商品が複数カテゴリに属しているときに、同じ商品が重複せず返ってくるテスト' do
      expect(product.related_products).to match_array(other_products)
    end

# 同じ変数で比較しない
    it '同じ商品が複数カテゴリに属しているときに、関連商品に重複がないことだけをテスト' do
      expect(product.related_products.map(&:id).size).to eq(product.related_products.map(&:id).uniq.size)
    end

    it '関連商品が1つのtaxonカテゴリにしか属していないとき関連商品が重複しないテスト' do
      expect(product.related_products.map(&:id).uniq).to match_array(other_products.map(&:id))
    end

    it '一緒に見られている商品の場所で現在の商品が関連商品として含まれないテスト' do
      expect(product.related_products).not_to include(product.name)
    end
  end
end

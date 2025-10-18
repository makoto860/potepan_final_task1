require 'rails_helper'

RSpec.describe "Categories/show/:id", type: :request do
  let(:root_taxon) { create(:taxon, name: "Categories") }
  let(:other_parent_taxon) { create(:taxon, parent: root_taxon) }
  let(:taxon) { create(:taxon, name: 'taxon') }
  # 画像がない商品がテスト対象に含まれないように実装
  # 別カテゴリ商品に画像を付ける
  let!(:product) do
    product = create(:product, price: 1, taxons: [other_parent_taxon])
    create(:image, viewable: product.master)
    product
  end

  # 他の別カテゴリ商品に画像を付ける
  let!(:other_product) do
    product = create(:product, price: 2, taxons: [taxon])
    create(:image, viewable: product.master)
    product
  end

  before do
    get category_path(taxon.id)
  end

  it "product.nameが含まれないこと" do
    expect(response.body).not_to include product.name
  end

  context "when other_parent_taxon.id" do
    before { get category_path(other_parent_taxon.id) }
    it 'product.nameが含まれること' do
      expect(response.body).to include(product.name)
    end

    it 'taxon.nameが含まれないこと' do
      expect(response.body).not_to include(taxon.name)
    end

    it 'other_parent_taxon.nameが含まれること' do
      expect(response.body).to include(other_parent_taxon.name)
    end
  end
end

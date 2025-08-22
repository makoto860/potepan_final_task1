RSpec.describe "商品ページ", type: :system do
  let(:image) { create(:image) }
  let(:product) { create(:product, name: 'productはtaxonに属している', taxons: [taxon]) }
  let(:taxon) { create(:taxon, name: 'Clothing', parent: parent_taxon) }
  let(:parent_taxon) { create(:taxon, name: 'parent_taxon作成') }

  before do
    driven_by :rack_test
  end

  describe "パンくずリストのテスト" do
    let(:parent_taxon) { create(:taxon, name: "Clothing", taxonomy: taxonomy) }
    let(:taxon) { create(:taxon, name: "Clothing", parent: parent_taxon, taxonomy: taxonomy) }
    let(:product) { create(:product, name: 'productはtaxonに属している', taxons: [taxon]) }
    let(:taxonomy) { create(:taxonomy, name: "Categories") }

    before do
      driven_by :rack_test
      visit spree.product_path(product)
      puts page.html
    end

  end
end

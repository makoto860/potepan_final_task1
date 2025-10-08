# system/products_spec.rb
require 'rails_helper'

RSpec.describe "商品ページ", type: :system do
  let(:root) { create(:taxon, parent: nil) }
  let(:other_taxon) { create(:taxon, parent: root) }
  let(:taxon) { create(:taxon, name: '子カテゴリー', parent: other_taxon) }
  let!(:product) { create(:product, taxons: [taxon]) }
  let(:image) { create(:image) }

  before do
    product.images << image
    visit product_path(product.id)
  end

  describe "Container ProductsContainer CrassのTest" do
    it "ProductDetail__name Crass内でproduct.nameが表示されること" do
      within('.ProductDetail__name') do
        expect(page).to have_content(product.name)
      end
    end
  end

  describe "Breadcrumb Test" do
    it "Breadcrumbでtaxon.nameクリックでtaxon.name一覧へ遷移すること" do
      within('.Breadcrumb') do
        click_on taxon.name
        expect(current_path).to eq category_path(taxon.id)
      end
    end

    it "Breadcrumbでother_taxonリンクが表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_link(other_taxon.name)
      end
    end

    it "Breadcrumbでtaxon.nameリンクが表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_link(taxon.name)
      end
    end

    it "Breadcrumbでproduct.nameが表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_content(product.name)
      end
    end
  end
end

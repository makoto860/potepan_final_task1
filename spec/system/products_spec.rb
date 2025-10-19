require 'rails_helper'

RSpec.describe "product/show/:id", type: :system do
  let(:root) { create(:taxon, name: "Categories") }
  let(:other_taxon) { create(:taxon, parent: root) }
  let(:taxon) { create(:taxon, name: 'taxon', parent: other_taxon) }
  let!(:product) { create(:product, taxons: [taxon]) }
  let(:image) { create(:image) }

  before do
    product.images << image
    visit product_path(product.id)
  end

  describe "Crass Container ProductsContainer Test" do
    it "Crass ProductDetail__name, product.nameが表示されること" do
      within('.ProductDetail__name') do
        expect(page).to have_content(product.name)
      end
    end
  end

  describe "shared/_breadcrumb.html.erb Test" do
    it "Breadcrumbでtaxon.nameをクリックすると、そのカテゴリの商品一覧ページへ遷移すること" do
      within('.Breadcrumb') do
        click_on taxon.name
        expect(current_path).to eq category_path(taxon.id)
      end
    end

    it "Breadcrumbでother_taxon linkが表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_link(other_taxon.name)
      end
    end

    it "Breadcrumbでtaxon.name linkが表示されること" do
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

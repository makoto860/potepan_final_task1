#　system/products_spec.rb
require 'rails_helper'

RSpec.describe "product/show/:id", type: :system do
  let(:root_taxon) { create(:taxon, name: "Categories") }
  let(:parent_taxon) { create(:taxon, parent: root_taxon) }
  let(:child_taxon) { create(:taxon, name: 'child', parent: parent_taxon) }
  let!(:product) { create(:product, taxons: [child_taxon]) }
  let(:image) { create(:image) }

  before do
    product.images << image
    visit product_path(product.id)
  end

  describe "class Container ProductsContainer Test" do
    it "class ProductDetail__name, product.nameが表示されること" do
      within('.ProductDetail__name') do
        expect(page).to have_content(product.name)
      end
    end
  end

  describe "shared/_breadcrumb.html.erb Test" do
    it "class Breadcrumbでchild_taxon.nameをクリックすると、そのカテゴリの商品一覧ページへ遷移すること" do
      within('.Breadcrumb') do
        click_on child_taxon.name
        expect(current_path).to eq category_path(child_taxon.id)
      end
    end

    it "class Breadcrumbでparent_taxon.nameリンクが表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_link(parent_taxon.name)
      end
    end

    it "class Breadcrumbでchild_taxon.nameリンクが表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_link(child_taxon.name)
      end
    end

    it "class Breadcrumbでproduct.nameが表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_content(product.name)
      end
    end
  end
end

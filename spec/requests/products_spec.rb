# requests/products_spec.rb
require 'rails_helper'

RSpec.describe "Products Page", type: :request do
  describe "GET /products/:id" do
    let!(:root_taxon) { create(:taxon, name: 'Categories', parent: nil) }
    let!(:taxon) { create(:taxon, parent: root_taxon) }
    let!(:product) { create(:product, taxons: [taxon]) }
    let!(:related_product) { create(:product, taxons: [taxon]) }
    let!(:unrelated_product) { create(:product) }
    let!(:image) { create(:image, viewable: product.master) }
    let!(:related_image) { create(:image, viewable: related_product.master) }

    before do
      get product_path(product.id)
    end

    it "関連商品が取得できていること" do
      expect(response.body).to include(related_product.name)
    end

    it "商品の名前を表示すること" do
      expect(response.body).to include(product.name)
    end

    it '商品詳細ページが200で返ること' do
      expect(response).to have_http_status(:ok)
    end

    it '価格が含まれること' do
      expect(response.body).to include product.display_price.to_s
    end
  end

  describe "Breadcrumb Test" do
    let(:root_category) { create(:taxon, name: 'Categories', parent: nil) }
    let(:parent_category) { create(:taxon, name: 'parent_category', parent: root_category) }
    let(:child_category) { create(:taxon) }
    let!(:product) { create(:product, taxons: [parent_category]) }

    before do
      get spree.product_path(product.id)
    end

    it "Breadcrumbに最上位カテゴリCategoriesが含まれること" do
      expect(response.body).to include root_category.name
    end

    it "Breadcrumbにchild_category.nameが含まれないこと" do
      expect(response.body).not_to include child_category.name
    end

    it "Breadcrumbにparent_category.nameが含まれること" do
      expect(response.body).to include parent_category.name
    end
  end
end

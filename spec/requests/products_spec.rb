# requests/products_spec.rb
require 'rails_helper'

RSpec.describe "Products Page", type: :request do
  describe "GET /products/:id" do
    let!(:root_taxon) { create(:taxon, name: "Categories") }
    let(:taxon) { create(:taxon, name: "タクソン", parent: root_taxon) }
    let!(:product) { create(:product, name: "商品", taxons: [taxon]) }
    let(:image) { create(:image) }
    let!(:related_products) do
      products = create_list(:product, 4, name: "関連商品", taxons: [taxon])
      products.each_with_index do |p, i|
        p.update!(name: "related_products #{i + 1}", price: i + 21)
      end
      products
    end
    
    before do
      get spree.product_path(product.id)
    end

    it '商品名が含まれること' do
      expect(response.body).to include product.name
    end

    it '商品詳細ページが200で返ること' do
      expect(response).to have_http_status(:ok)
    end

    it '価格が含まれること' do
      expect(response.body).to include product.display_price.to_s
    end

    #it 'products/show.html.erbのファイル、RelatedProducts__titleクラスで一緒に見られている商品が4件取得できているテスト' do
      #related_products.each do |related_product|
        #expect(response.body).to include(related_product.name)
      #end
    #end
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

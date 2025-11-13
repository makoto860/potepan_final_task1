# spec/requests/products_spec.rb
require 'rails_helper'

RSpec.describe "Products Page", type: :request do
  describe "GET /products/:id" do
    let!(:root_taxon) { create(:taxon, name: 'Categories') }
    let!(:taxon) { create(:taxon, parent: root_taxon) }
    let!(:image) { create(:image) }
    let!(:product) do
      create(:product, taxons: [taxon]).tap do |product|
        product.images << image
      end
    end
    let!(:related_products) do
      create_list(:product, 4, taxons: [taxon]) do |related_product, i|
        related_product.name = "Related Product #{i + 1}"
        create(:image, viewable: related_product.master)
        related_product.save!
      end
    end
    let!(:unrelated_product) do
      create(:product, taxons: [taxon]).tap do |product|
        create(:image, viewable: product.master)
      end
    end

    before do
      get product_path(product.id)
    end

    it 'view一緒に見られる商品の場所で関連商品が最大4件まで含まれるテスト' do
      expect(response.body.scan(/<li class="RelatedProduct">/).size).to eq(4)
    end

    it "viewの一緒に見られている商品の場所で関連商品の名前が重複せずにそれぞれ含まれること" do
      expect(response.body.scan(/Related Product 1/).count).to eq(1)
      expect(response.body.scan(/Related Product 2/).count).to eq(1)
      expect(response.body.scan(/Related Product 3/).count).to eq(1)
      expect(response.body.scan(/Related Product 4/).count).to eq(1)
    end

    it "viewの一緒に見られる商品の場所で5件目は関連商品に含まれないこと" do
      expect(response.body).not_to include(unrelated_product.name)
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

require 'rails_helper'

RSpec.describe "Products", type: :request do
  describe "breadcrumbのテスト" do
    let(:root_taxon) { create(:taxon, name: 'root', parent: nil) }
    let(:taxon) { create(:taxon, parent: root_taxon) }
    let(:different_category) { create(:taxon, name: "diffrent", parent: taxon) }
    let(:ancestor_category) { create(:taxon, parent: different_category) }
    let(:product) { create(:product, taxons: [taxon]) }

    before { get product_path(product.id) }

    it "パンくずで最上位カテゴリが含まないこと" do
      expect(response.body).not_to include root_taxon.name
    end

    it "パンくずで紐づいていない別カテゴリが含まないこと" do
      expect(response.body).not_to include different_category.name
    end

    it "パンくずで祖先カテゴリが含まないこと" do
      expect(response.body).to include ancestor_category.name
    end
  end

  describe "GET /products/:id" do
    let(:taxon) { create(:taxon) }
    let!(:product) { create(:product, taxons: [taxon]) }

    before { get product_path(product.id) }

    it '正常に別カテゴリーの商品名が含まれること' do
      expect(response.body).to include product.name
    end

    it '商品詳細ページが含まれること' do
      expect(response).to have_http_status(:ok)
    end

    it '正常に価格が含まれること' do
      expect(response.body).to include product.display_price.to_s
    end
  end
end

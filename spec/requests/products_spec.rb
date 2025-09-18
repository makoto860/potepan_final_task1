require 'rails_helper'

RSpec.describe "Products", type: :request do
  describe "パンくずリストの表示" do
    let!(:root_taxon) { create(:taxon, name: '最上位カテゴリ', parent: nil) }
    let!(:taxon) { create(:taxon, parent: root_taxon) }
    let!(:different_category) { create(:taxon, name: "other", parent: taxon) }
    let!(:ancestor_category) { create(:taxon, parent: different_category) }
    let!(:product) { create(:product, taxons: [taxon]) }

    before { get product_path(product.id) }

    it "最上位カテゴリが表示されないこと" do
      expect(response.body).not_to include root_taxon.name
    end

    it "紐づいていない別カテゴリが表示されないこと" do
      expect(response.body).not_to include different_category.name
    end

    it "祖先カテゴリが表示されること" do
      expect(response.body).to include ancestor_category.name
    end
  end

  describe "GET /products/:id" do
    let(:taxon) { create(:taxon) }
    let!(:product) { create(:product, name: 'プロダクト名', taxons: [taxon]) }

    before { get product_path(product.id) }

    it '正常に別カテゴリーの商品名が取得できていること' do
      expect(response.body).to include 'プロダクト名'
    end
  
    it '商品詳細ページが表示できること' do
      expect(response).to have_http_status(:ok)
    end

    it '正常に価格が取得できていること' do
      expect(response.body).to include product.display_price.to_s
    end
  end
end

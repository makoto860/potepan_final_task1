require 'rails_helper'

RSpec.describe "Products", type: :request do
  let(:image) { create(:image) }
  let(:root_taxon) { create(:taxon, name: 'ルート', parent: nil) }
  let(:other_taxon) { create(:taxon, name: 'カテゴリーA', parent: root_taxon) }
  let(:taxon) { create(:taxon, name: 'カテゴリーB', parent: other_taxon) }
  let!(:product) { create(:product, name: 'プロダクト名', taxons: [taxon]) }

  describe "GET /products/:id" do
    before do
      product.images << image
      get product_path(product.id)
    end

    it '商品詳細ページが表示できること' do
      expect(response).to have_http_status(:ok)
    end

    it '正常に商品の名前が取得できていること' do
      expect(response.body).to include 'プロダクト名'
    end

    it '正常に価格が取得できていること' do
      expect(response.body).to include product.display_price.to_s
    end

    it 'カテゴリーAを含んでいること' do
      expect(response.body).to include 'カテゴリーA'
    end

    it 'カテゴリーBを含んでいること' do
      expect(response.body).to include 'カテゴリーB'
    end
  end
end

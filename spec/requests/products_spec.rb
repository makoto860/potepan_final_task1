require 'rails_helper'

RSpec.describe "Products", type: :request do
  let(:product) { create(:product) }
  let(:image) { create(:image) }
  let(:taxon) { create(:taxon) }
  let(:product) { create(:product, taxon_ids: [taxon.id]) }

  describe "GET /products/:id" do
    before do
      product.images << image
      get product_path(product.id)
    end

    it '商品詳細ページが表示できること' do
      expect(response).to have_http_status(:ok)
    end

    it '正常に商品の名前が取得できていること' do
      expect(response.body).to include product.name
    end

    it '正常に価格が取得できていること' do
      expect(response.body).to include product.display_price.to_s
    end
  end
end

require 'rails_helper'
require 'spree/testing_support/factories'#←これを追加する

RSpec.describe "Potepan::Products", type: :request do
  let!(:product) { create(:product) }
  let!(:image) { create(:image) }

  before do
    product.images << image
    get product_show_path(product.id)
  end

  describe "正常" do
    it "商品詳細ページが表示できること" do
      expect(response).to have_http_status(:ok)
    end
  end

  #  describe "GET potepan/products#show" do
  #    it "work" do
  #        expect(response).to be_successful
  #        expect(response).to have_http_status 200
  #    end
  #  end
end

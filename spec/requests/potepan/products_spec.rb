require 'rails_helper'

RSpec.describe "Potepan::Products", type: :request do
  describe "GET /products/:id" do

    it "正常に商品詳細ページにアクセスできること" do
      visit get product_show_path(@product.id)
      expect(page).to have_http_status
    end
  end

  #  describe "GET potepan/products#show" do
  #    it "work" do
  #        expect(response).to be_successful
  #        expect(response).to have_http_status 200
  #    end
  #  end
end

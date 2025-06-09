# frozen_string_literal: true

require 'rails_helper'
require 'spree/testing_support/factories'

RSpec.describe "商品詳細ページ", type: :request do
  let!(:product) { create(:product) }
  let!(:image) { create(:image) }

  describe "GET /products/:id" do
    before do
      product.images << image
      get potepan_product_path(product.id)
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

    #  describe "GET potepan/products#show" do
    #    it "work" do
    #        expect(response).to be_successful
    #        expect(response).to have_http_status 200
    #    end
    #  end
  end
end

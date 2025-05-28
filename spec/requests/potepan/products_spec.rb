require 'rails_helper'

RSpec.describe "Potepan::Products", type: :request do
#  describe "GET potepan/products#show" do  
    # 正常にレスポンスを返すこと
#    it "200のレスポンスとレスポンスに成功すること" do
#        expect(response).to be_successful
#        expect(response).to have_http_status 200
#    end
#  end


  describe "GET /products/:id" do
    it "アクセスできること" do
      get "/potepan/product"
      expect(response).to have_http_status(:success)
    end
  end
end

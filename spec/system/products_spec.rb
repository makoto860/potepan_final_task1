require 'rails_helper'

RSpec.describe "商品ページ", type: :system do
  let(:image) { create(:image) }
  let(:product) { create(:product, taxons: [taxon], name: 'product名') }
  let(:taxon) { create(:taxon, name: 'taxon名') }

  before do
    product.images << image
  end

  context "パンくずリストのテスト" do
    it "product名があること" do
      visit product_path(product.id)
      within('.Breadcrumb') do
        expect(page).to have_content(product.name)
      end
    end
  end
end

require 'rails_helper'

RSpec.describe "商品ページ", type: :system do
  let(:image) { create(:image) }
  let(:product) { create(:product, taxons: [taxon], name: 'product名') }
  let(:taxon) { create(:taxon, name: 'タクソン', parent: parent_taxon) }
  let(:parent_taxon) { create(:taxon, name: 'Clothig') }

  before do
    product.images << image
    visit product_path(product.id)
  end

  it "product名があること" do
  end

  it "product名があること" do
    visit product_path(product.id)
    within('.ProductDetail__name') do
      expect(page).to have_content product.name
    end
  end

  context "パンくずリストのテスト" do
    it "product名があること" do
      visit product_path(product.id)
      within('.Breadcrumb') do
        expect(page).to have_content product.name
      end
    end
  end
end

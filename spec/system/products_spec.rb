require 'rails_helper'

RSpec.describe "商品ページ", type: :system do
  let(:product) { create(:product) }

  let(:image) { create(:image) }

  let(:taxon) { create(:taxon) }

  let(:product) { create(:product, taxons: [taxon]) }

  let(:product) { create(:product, taxon_ids: taxon.id) }

  before do
    product.images << image
    visit product_path(product.id)
  end

  it "Shirts,Hoodie,T-Shirts,Caps,Bags,Mugsをクリックするとカテゴリーパスで商品一覧が表示されること" do
    click_link taxon.name
    expect(current_path).to eq category_path(taxon.id)
  end

  it '商品名が表示されていること' do
    expect(page).to have_selector('.Breadcrumb__item', text: product.name)
  end
end

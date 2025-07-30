require 'rails_helper'

RSpec.describe "商品ページ", type: :system do
  let(:product) { create(:product) }
  let(:taxon) { create(:taxon) }

  let(:product) { create(:product, taxons: [taxon]) }

  let(:image) { create(:image) }


  before do
    product.images << image
    visit product_path(product.id)
  end

  it 'プロダクトページでShirts,Hoodie,T-Shirts,Caps,Bags,Mugsをクリックすると子のカテゴリー一覧が表示されること' do
    click_on 'taxon.name'
    expect(current_path).to eq category_path(@taxon.id)
  end
end

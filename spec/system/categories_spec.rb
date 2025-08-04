require 'rails_helper'

RSpec.describe "カテゴリーページ", type: :system do
  let(:product) { create(:product) }

  let(:image) { create(:image) }

  let(:taxon) { create(:taxon) }

  let(:product) { create(:product, taxons: [taxon]) }

  let(:product) { create(:product, taxon_ids: taxon.id) }

  let(:parent_taxon) { create(:taxon) }

  let(:taxon) { create(:taxon, parent: parent_taxon) }

  before do
    product.images << image
    visit category_path(product.taxons.first.id)
  end

  it "Shirts,Hoodie,T-Shirts,Caps,Bags,Mugsが表示されること" do
    expect(page).to have_selector('.Breadcrumb__item', text: taxon.name)
  end

  it 'ホームを押すとホーム画面が表示されること' do
    click_on 'ホーム'
    expect(current_path).to eq root_path
  end

  it 'Clouthingが表示されていること' do
    expect(page).to have_selector('.Breadcrumb__item', text: taxon.parent.name)
  end

  it '商品名が表示されていること' do
    expect(page).to have_selector('.CategoryProduct__name', text: product.name)
  end
end

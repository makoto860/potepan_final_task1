require 'rails_helper'
RSpec.describe "カテゴリーページ", type: :system do
  let(:image) { create(:image) }
  let(:product) { create(:product, taxons: [taxon]) }
  let(:parent_taxon) { create(:taxon, name: "Clothing") }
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

  it 'Clothingが表示されていること' do
    expect(page).to have_selector('.Breadcrumb__item', text: taxon.parent.name)
  end

  it '商品名が表示されていること' do
    expect(page).to have_selector('.CategoryProduct__name', text: product.name)
  end

  describe "パンくずリストのテスト" do
    before do
      visit category_path(taxon.id)
    end

    context "Clothingがある場合" do
      it "Clothingのリンクが表示されること" do
        expect(page).to have_link "Clothing", href: category_path(parent_taxon.id)
      end
    end

    context "Clothingがない場合" do
      let(:parent_taxon) { create(:taxon) }

      let(:taxon) { create(:taxon, name: 'Caps, Bags, Mugs', parent: parent_taxon) }

      it 'Clothingが表示されないこと' do
        expect(page).not_to have_content('Clothing')
      end
    end

  end

end

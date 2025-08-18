require 'rails_helper'

RSpec.describe "カテゴリーページ", type: :system do
  let(:image) { create(:image) }
  let(:product) { create(:product, name: 'productはtaxonに属している', taxons: [taxon]) }
  let(:parent_taxon) { create(:taxon, name: "Clothing") }
  let(:taxon) { create(:taxon, name: 'taxonの名前', parent: parent_taxon) }

  before do
    product.images << image
    visit category_path(taxon.id)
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
    context "Clothingがある場合" do
      it "Clothingのリンクが表示されること" do
        expect(page).to have_link "Clothing", href: category_path(parent_taxon.id)
      end

      it "taxonの名前があること" do
        expect(page).to have_selector('a.Breadcrumb__item--link', text: taxon.name)
      end

      it "プロダクトの名前があること" do
        expect(page).to have_content(product.name)
      end
    end

    context "Clothingがない場合" do
      let(:parent_taxon) { create(:taxon, name: '親カテゴリー') }

      it 'Clothingが表示されないこと' do
        expect(page).not_to have_content('Clothing')
      end

      it 'taxonのリンクがあること' do
        expect(page).to have_link(taxon.name)
      end

      it 'productの名前があること' do
        expect(page).to have_content(product.name)
      end
    end
  end
end

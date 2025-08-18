require 'rails_helper'

RSpec.describe "商品ページ", type: :system do
  let(:image) { create(:image) }
  let(:product) { create(:product, taxon_ids: taxon.id) }
  let(:taxon) { create(:taxon, parent: parent_taxon) }
  let(:parent_taxon) { create(:taxon) }

  before do
    product.images << image
    visit product_path(product.id)
  end

  it 'clouthingが表示されていること' do
    expect(page).to have_selector('.Breadcrumb__item', text: taxon.parent.name)
  end

  it "Shirts,Hoodie,T-Shirts,Caps,Bags,Mugsをクリックすると商品一覧が表示されること" do
    click_link taxon.name
    expect(current_path).to eq category_path(taxon.id)
  end

  it '商品名が表示されていること' do
    expect(page).to have_selector('.Breadcrumb__item', text: product.name)
  end

  describe "パンくずリストのテスト" do
    context "親カテゴリーClothingがあるとき" do
      let!(:taxonomy) { create(:taxonomy, name: "category") }
      let!(:root_taxon) { create(:taxon, taxonomy: taxonomy, name: "root") }
      let!(:parent_taxon) { create(:taxon, taxonomy: taxonomy, parent: root_taxon, name: "Clothing") }
      let!(:taxon) { create(:taxon, taxonomy: taxonomy, parent: parent_taxon, name: "taxonカテゴリー") }
      let!(:product) { create(:product, taxons: [taxon], name: "product作成") }

      it "Clothingリンクがあること" do
        expect(page).to have_link "Clothing", href: category_path(parent_taxon.id)
      end

      it "taxonリンクがあること" do
        expect(page).to have_link taxon.name, href: category_path(taxon.id)
      end

      it "productの名前があること" do
        expect(page).to have_content product.name
      end
    end

    context "親カテゴリーがClothingでないとき" do
      it "Clothingリンクがないこと" do
        expect(page).not_to have_link "Clothing", href: category_path(parent_taxon.id)
      end

      it "taxonリンクがあること" do
        expect(page).to have_link taxon.name, href: category_path(taxon.id)
      end

      it "productの名前があること" do
        expect(page).to have_content product.name
      end
    end
  end
end

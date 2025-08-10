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

  describe "商品ページ", do
    context "パンくずリストのテスト" do
      let!(:taxonomy) { create(:taxonomy) }
      let!(:root_taxon) { create(:taxon, taxonomy: taxonomy) }
      let!(:clothing) { create(:taxon, taxonomy: taxonomy, parent: root_taxon, name: "Clothing") }
      let!(:taxon) { create(:taxon, taxonomy: taxonomy, parent: clothing) }
      let!(:product) { create(:product, taxons: [taxon]) }

      it "Clothingがあること" do
        visit spree.product_path(product.id)
        expect(page).to have_link('Clothing', href: "/products/#{id}")
      end
    end
  end
end

require 'rails_helper'

RSpec.describe "商品ページ", type: :system do
  let(:image) { create(:image) }
  let(:taxon) { create(:taxon, name: 'タクソン', parent: parent_taxon) }
  let(:parent_taxon) { create(:taxon, name: 'Clothig') }
  let(:product) { create(:product, name: 'プロダクト名', taxons: [taxon]) }

  before do
    product.images << image
    visit product_path(product.id)
  end

  it "product名があること" do
    within('.ProductDetail__name') do
      expect(page).to have_content product.name
    end
  end

  context "パンくずリストのテスト" do
    it "taxon.nameリンククリックでtaxon.name一覧へ遷移すること" do
      within('.Breadcrumb') do
        click_on taxon.name
        expect(current_path).to eq category_path(taxon.id)
      end
    end

    it "taxon名があること" do
      within('.Breadcrumb') do
        expect(page).to have_link('タクソン')
      end
    end

    it "product名があること" do
      within('.Breadcrumb') do
        expect(page).to have_content product.name
      end
    end
  end
end

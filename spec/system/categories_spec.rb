require 'rails_helper'

RSpec.describe "カテゴリーページ", type: :system do
  let(:image) { create(:image) }
  let(:product) { create(:product, name: 'プロダクト', taxons: [taxon]) }
  let(:taxon) { create(:taxon, name: 'タクソン', parent: parent_taxon) }
  let(:parent_taxon) { create(:taxon, name: 'Clothing') }

  before do
    product.images << image
  end

  it '商品名があること' do
    visit category_path(taxon.id)
    within('.CategoryProduct__name') do
      expect(page).to have_content product.name
      puts page.html
    end
  end

  context "パンくずリスト" do
    it '商品名がないこと' do
      visit category_path(taxon.id)
      within('.Breadcrumb') do
        expect(page).not_to have_content product.name
      end
    end

    it "taxon名のリンクがある" do
      visit category_path(taxon.id)
      within('.Breadcrumb') do
        expect(page).to have_link taxon.name
      end
    end
  end
end

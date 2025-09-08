require 'rails_helper'

RSpec.describe "商品ページ", type: :system do
  let(:image) { create(:image) }
  let(:root_taxon) { create(:taxon, name: 'ルート', parent: nil) }
  let(:other_taxon) { create(:taxon, name: 'カテゴリーA', parent: root_taxon) }
  let(:taxon) { create(:taxon, name: 'カテゴリーB', parent: other_taxon) }
  let!(:product) { create(:product, name: 'プロダクト名', taxons: [taxon]) }

  before do
    product.images << image
    visit product_path(product.id)
  end

  describe "Container ProductsContainer内ののテスト" do
    it "プロダクト名が表示されること" do
      within('.ProductDetail__name') do
        expect(page).to have_content 'プロダクト名'
      end
    end
  end

  describe "複数階層ある状態のパンくず" do
    it "カテゴリーBクリックでカテゴリーB一覧へ遷移すること" do
      within('.Breadcrumb') do
        click_on 'カテゴリーB'
        expect(current_path).to eq category_path(taxon.id)
      end
    end

    it "カテゴリーAリンクが表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_link 'カテゴリーA'
      end
    end

    it "カテゴリーBリンクが表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_link 'カテゴリーB'
      end
    end

    it "プロダクト名が表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_content 'プロダクト名'
      end
    end
  end
end

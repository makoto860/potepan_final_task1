require 'rails_helper'

RSpec.describe "商品ページ", type: :system do
  let(:root_taxon) { create(:taxon, parent: nil) }
  let(:other_taxon) { create(:taxon, parent: root_taxon) }
  let(:taxon) { create(:taxon, name: '子カテゴリー', parent: other_taxon) }
  let!(:product) { create(:product, taxons: [taxon]) }

  before do
    visit product_path(product.id)
  end

  describe "Container ProductsContainerクラスのテスト" do
    it "プロダクト名が表示されること" do
      within('.ProductDetail__name') do
        expect(page).to have_content(product.name)
      end
    end
  end

  describe "複数階層ある状態のパンくず" do
    it "カテゴリーBクリックでカテゴリーB一覧へ遷移すること" do
      within('.Breadcrumb') do
        click_on taxon.name
        expect(current_path).to eq category_path(taxon.id)
      end
    end

    it "カテゴリーAリンクが表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_link(other_taxon.name)
      end
    end

    it "カテゴリーBリンクが表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_link(taxon.name)
      end
    end

    it "プロダクト名が表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_content(product.name)
      end
    end
  end
end

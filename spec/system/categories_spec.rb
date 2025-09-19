require 'rails_helper'

RSpec.describe "カテゴリーページ", type: :system do
  let(:root_taxon) { create(:taxon, name: 'Categories', parent: nil) }
  let(:other_taxon) { create(:taxon, name: 'カテゴリーA', parent: root_taxon) }
  let(:taxon) { create(:taxon, name: 'カテゴリーB', parent: other_taxon) }
  let!(:product) { create(:product, name: 'プロダクト名', taxons: [taxon]) }

  describe "ヘッダーNavigationMenuListのテストをしたい" do
    before do
      visit category_path(other_taxon.id)
    end

    it "ヘッダーに最上位カテゴリ直下のカテゴリーが表示されること", js: true do
      expect(page).to have_selector('.NavigationMenuList', wait: 5)
      within(".NavigationMenuList") do
        expect(page).to have_content other_taxon.name
      end
    end
  end

  describe "複数階層ある状態のパンくず" do
    before do
      visit category_path(other_taxon.id)
    end

    it 'プロダクト名が表示されないこと' do
      within('.Breadcrumb') do
        expect(page).not_to have_content 'プロダクト名'
      end
    end

    it 'カテゴリーAリンクが表示されること' do
      within('.Breadcrumb') do
        expect(page).to have_link 'カテゴリーA'
      end
    end

    it 'カテゴリーBリンクが表示されないこと' do
      within('.Breadcrumb') do
        expect(page).not_to have_link 'カテゴリーB'
      end
    end

    it "カテゴリーAリンクが表示されること" do
      visit category_path(taxon.id)
      within('.Breadcrumb') do
        expect(page).to have_link 'カテゴリーA'
      end
    end

    it "カテゴリーBリンクが表示されること" do
      visit category_path(taxon.id)
      within('.Breadcrumb') do
        expect(page).to have_link 'カテゴリーB'
      end
    end
  end

  describe "CategoriesTitleクラス以下のテスト" do
    before do
      visit category_path(other_taxon.id)
    end

    it 'プロダクト名が表示されること' do
      within('.CategoryProduct__name') do
        expect(page).to have_content 'プロダクト名'
      end
    end

    it 'カテゴリーAが表示されること' do
      within('.CategoriesTitle') do
        expect(page).to have_content 'カテゴリーA'
      end
    end

    it 'カテゴリーBが表示されないこと' do
      within('.CategoriesTitle') do
        expect(page).not_to have_content 'カテゴリーB'
      end
    end

    it 'カテゴリーAが表示されないこと' do
      visit category_path(taxon.id)
      within('.CategoriesTitle') do
        expect(page).not_to have_content 'カテゴリーA'
      end
    end

    it 'カテゴリーBが表示されること' do
      visit category_path(taxon.id)
      within('.CategoriesTitle') do
        expect(page).to have_content 'カテゴリーB'
      end
    end

    it 'プロダクト名が表示されること' do
      visit category_path(taxon.id)
      within('.CategoryProduct__name') do
        expect(page).to have_content 'プロダクト名'
      end
    end
  end
end

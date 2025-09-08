require 'rails_helper'

RSpec.describe "カテゴリーページ", type: :system do
  let(:image) { create(:image) }
  let(:root_taxon) { create(:taxon, name: 'ルート', parent: nil) }
  let(:other_taxon) { create(:taxon, name: 'カテゴリーA', parent: root_taxon) }
  let(:taxon) { create(:taxon, name: 'カテゴリーB', parent: other_taxon) }
  let!(:product) { create(:product, name: 'プロダクト名', taxons: [taxon]) }

  before do
    product.images << image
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

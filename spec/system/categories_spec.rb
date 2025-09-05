# spec/system/categories_spec.rb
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

    it 'プロダクト名が含まれないこと' do
      within('.Breadcrumb') do
        expect(page).not_to have_link 'プロダクト名'
      end
    end

    it 'カテゴリーAリンクがあること' do
      within('.Breadcrumb') do
        expect(page).to have_link 'カテゴリーA'
      end
    end

    it 'カテゴリーBリンクがないこと' do
      within('.Breadcrumb') do
        expect(page).not_to have_link 'カテゴリーB'
      end
    end

    it "カテゴリーBのリンクがあること" do
      visit category_path(taxon.id)
      within('.Breadcrumb') do
        expect(page).to have_link 'カテゴリーB'
      end
    end
  end

  describe "CategoryProducts以下のテスト" do
    before do
      visit category_path(other_taxon.id)
    end

    it 'プロダクト名があること' do
      within('.CategoryProduct__name') do
        expect(page).to have_content 'プロダクト名'
      end
    end

    it 'プロダクト名があること' do
      within('.CategoryProduct__name') do
        expect(page).to have_content 'プロダクト名'
      end
    end

    it 'カテゴリーBがないこと' do
      within('.CategoryProduct__name') do
        expect(page).not_to have_link 'カテゴリーB'
      end
    end

    it 'プロダクト名があること' do
      visit category_path(taxon.id)
      within('.CategoryProduct__name') do
        expect(page).to have_content 'プロダクト名'
      end
    end

    it 'プロダクト名があること' do
      visit category_path(taxon.id)
      within('.CategoryProduct__name') do
        expect(page).to have_content 'プロダクト名'
      end
    end
  end
end

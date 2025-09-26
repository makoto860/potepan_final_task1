# spec/system/categories_spec.rb
require 'rails_helper'

RSpec.describe "カテゴリーページ", type: :system do
  let(:root_taxon) { create(:taxon, name: 'Categories', parent: nil) }
  let(:other_taxon) { create(:taxon, name: '別カテゴリー', parent: root_taxon) }
  let(:taxon) { create(:taxon, name: '子カテゴリー', parent: other_taxon) }
  let!(:product) { create(:product, name: '商品名', price: 1, taxons: [taxon]) }
  let!(:other_product) { create(:product, name: '別カテゴリーの商品名', price: 2, taxons: [other_taxon]) }

  describe "複数階層ある状態のパンくず" do
    before do
      visit category_path(other_taxon.id)
    end

    it '別カテゴリーリンクが表示されること' do
      within('.Breadcrumb') do
        expect(page).to have_link '別カテゴリー'
      end
    end

    it "パンくずリストにホームが表示されており、クリックでトップに遷移できること" do
      within('.Breadcrumb') do
        click_on 'ホーム'
        expect(current_path).to eq root_path
      end
    end

    it '商品名が表示されないこと' do
      within('.Breadcrumb') do
        expect(page).not_to have_content '商品名'
      end
    end

    it '別カテゴリーリンクが表示されること' do
      within('.Breadcrumb') do
        expect(page).to have_link '別カテゴリー'
      end
    end

    it '子カテゴリーリンクが表示されないこと' do
      within('.Breadcrumb') do
        expect(page).not_to have_link '子カテゴリー'
      end
    end

    it "別カテゴリーリンクが表示されること" do
      visit category_path(taxon.id)
      within('.Breadcrumb') do
        expect(page).to have_link '別カテゴリー'
      end
    end

    it "子カテゴリーリンクが表示されること" do
      visit category_path(taxon.id)
      within('.Breadcrumb') do
        expect(page).to have_link '子カテゴリー'
      end
    end
  end

  describe "NavigationMenuListのテスト" do
    before do
      visit category_path(other_taxon.id)
    end

    it "ヘッダーに最上位カテゴリ直下のカテゴリーが表示されること", js: true do
      within(".NavigationMenuList") do
        expect(page).to have_content other_taxon.name
      end
    end

    it "ヘッダーに最上位カテゴリ直下ではないカテゴリーが表示されないこと" do
      within(".NavigationMenuList") do
        expect(page).not_to have_content taxon.name
      end
    end
  end

  describe "CategoryProducts__listクラス以下のテスト" do
    before do
      visit category_path(other_taxon.id)
    end

    it "別カテゴリーの商品価格が表示されないこと" do
      visit category_path(taxon.id)
      within(".CategoryProducts__list") do
        expect(page).not_to have_content other_product.display_price
      end
    end

    it "別カテゴリーの商品名が表示されないこと" do
      visit category_path(taxon.id)
      within(".CategoryProducts__list") do
        expect(page).not_to have_content other_product.name
      end
    end

    it "商品名が表示されること" do
      visit category_path(taxon.id)
      within(".CategoryProducts__list") do
        expect(page).to have_content(product.name)
      end
    end

    it '別カテゴリーの商品名が表示されること' do
      within('.CategoryProducts__list') do
        expect(page).to have_content '別カテゴリーの商品名'
      end
    end

    it '子カテゴリーが表示されないこと' do
      within('.CategoriesTitle') do
        expect(page).not_to have_content '子カテゴリー'
      end
    end

    it '別カテゴリーが表示されないこと' do
      visit category_path(taxon.id)
      within('.CategoriesTitle') do
        expect(page).not_to have_content '別カテゴリー'
      end
    end

    it '子カテゴリーが表示されること' do
      visit category_path(taxon.id)
      within('.CategoriesTitle') do
        expect(page).to have_content '子カテゴリー'
      end
    end
  end
end

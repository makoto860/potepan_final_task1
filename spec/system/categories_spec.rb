require 'rails_helper'

RSpec.describe "カテゴリーページ", type: :system do
  let(:root_taxon) { create(:taxon, name: 'Categories', parent: nil) }
  let(:other_taxon) { create(:taxon, name: '別カテゴリー', parent: root_taxon) }
  let(:taxon) { create(:taxon, parent: other_taxon) }
  let!(:product) { create(:product, price: 1, taxons: [taxon]) }
  let!(:other_product) { create(:product, price: 2, taxons: [other_taxon]) }

  describe "breadcrumbのテスト" do
    before do
      visit category_path(other_taxon.id)
    end

    it 'パンくずリストで別カテゴリーリンクが表示されること' do
      within('.Breadcrumb') do
        expect(page).to have_link(other_taxon.name)
      end
    end

    it "パンくずリストにホームが表示されており、クリックでトップに遷移できること" do
      within('.Breadcrumb') do
        click_on 'ホーム'
        expect(current_path).to eq root_path
      end
    end

    it 'パンくずリストに別カテゴリーの商品名が表示されないこと' do
      within('.Breadcrumb') do
        expect(page).not_to have_content(product.name)
      end
    end

    it 'パンくずリストに別カテゴリーリンクが表示されること' do
      within('.Breadcrumb') do
        expect(page).to have_link(other_taxon.name)
      end
    end

    it 'パンくずリストにtaxonリンクが表示されないこと' do
      within('.Breadcrumb') do
        expect(page).not_to have_link(taxon.name)
      end
    end

    it "パンくずリストに別カテゴリーリンクが表示されること" do
      visit category_path(taxon.id)
      within('.Breadcrumb') do
        expect(page).to have_link(other_taxon.name)
      end
    end

    it "パンくずリストにtaxonリンクが表示されること" do
      visit category_path(taxon.id)
      within('.Breadcrumb') do
        expect(page).to have_link(taxon.name)
      end
    end
  end

  describe "NavigationMenuListクラスのテスト" do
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

  describe "CategoryProducts__listクラスのテスト" do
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
        expect(page).to have_content(other_product.name)
      end
    end

    it 'taxon名が表示されないこと' do
      within('.CategoriesTitle') do
        expect(page).not_to have_content(taxon.name)
      end
    end

    it '別カテゴリーが表示されないこと' do
      visit category_path(taxon.id)
      within('.CategoriesTitle') do
        expect(page).not_to have_content(other_taxon.name)
      end
    end

    it 'taxon名が表示されること' do
      visit category_path(taxon.id)
      within('.CategoriesTitle') do
        expect(page).to have_content(taxon.name)
      end
    end
  end
end

# system/categories_spec.rb
require 'rails_helper'

RSpec.describe "カテゴリーページ", type: :system do
  describe "header, ul Crass .NavigationMenuList Test" do
    let(:root) { create(:taxon, name: 'Categories', parent: nil) }
    let!(:clothing) { create(:taxon, name: 'Clothing', parent: root) }
    let!(:caps)     { create(:taxon, name: 'Caps', parent: root) }
    let!(:bags)     { create(:taxon, name: 'Bags', parent: root) }
    let!(:mugs)     { create(:taxon, name: 'Mugs', parent: root) }

    before do
      visit category_path(clothing.id)
    end

    it "header 最上位カテゴリ(Categories)が表示されないこと" do
      within(".NavigationMenuList") do
        expect(page).not_to have_content root.name
      end
    end

    it "header 最上位カテゴリ(Categories)下の(Clothing,Caps,Bags,Mugs)が表示されること" do
      within(".NavigationMenuList") do
        expect(page).to have_content clothing.name
        expect(page).to have_content caps.name
        expect(page).to have_content bags.name
        expect(page).to have_content mugs.name
      end
    end
  end
end
#let!(:product) { create(:product, price: 1, taxons: [taxon]) }
#let!(:other_product) { create(:product, price: 2, taxons: [other_taxon]) }

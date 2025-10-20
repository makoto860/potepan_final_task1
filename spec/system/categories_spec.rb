require 'rails_helper'

RSpec.describe "categories/show/:id", type: :system do
  let(:root) { create(:taxon, name: 'Categories', parent: nil) }

  describe ".Breadcrumb TEST" do
    let(:parent_category) { create(:taxon, parent: root) }
    let(:child_category) { create(:taxon, parent: parent_category) }
    let!(:product) do
      product = create(:product, price: 1, taxons: [child_category])
      create(:image, viewable: product.master)
      product
    end
    let!(:other_product) do
      product = create(:product, price: 2, taxons: [parent_category])
      create(:image, viewable: product.master)
      product
    end

    before do
      visit category_path(child_category.id)
    end

    it 'class Breadcrumb, parent_category.idではchild_category.nameリンクが表示されないこと' do
      visit category_path(parent_category.id)
      within('ul.Breadcrumb') do
        expect(page).not_to have_link(child_category.name, href: category_path(child_category.id))
      end
    end

    it "class Breadcrumb, child_category.idではchild_category.nameリンクが表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_link(child_category.name)
      end
    end

    it "class Breadcrumb, child_category.idではparent_category.nameが表示されること" do
      within('.Breadcrumb') do
        expect(page).to have_link(parent_category.name)
      end
    end

    it 'class Breadcrumb, child_category.idではchild_category.nameリンクが表示されること' do
      within('.Breadcrumb') do
        expect(page).to have_link(child_category.name)
      end
    end

    it "class Breadcrumb, child_category.idではホームが表示されており、clickでホームに遷移できること" do
      within('.Breadcrumb') do
        click_on 'ホーム'
        expect(current_path).to eq root_path
      end
    end

    it 'class Breadcrumb, child_category.idではproduct.nameが表示されないこと' do
      within('.Breadcrumb') do
        expect(page).not_to have_content(product.name)
      end
    end

    it 'class Breadcrumb, child_category.idではparent_category.nameリンクが表示されること' do
      within('.Breadcrumb') do
        expect(page).to have_link(parent_category.name)
      end
    end
  end

  describe "categories/show/id, ul Class CategoryProducts__list, in products/_product TEST" do
    let(:other_taxon) { create(:taxon, parent: root) }
    let(:taxon) { create(:taxon, parent: other_taxon) }
    let!(:product) do
      product = create(:product, price: 1, taxons: [taxon])
      create(:image, viewable: product.master)
      product
    end
    let!(:other_product) do
      product = create(:product, price: 2, taxons: [other_taxon])
      create(:image, viewable: product.master)
      product
    end

    before do
      visit category_path(taxon.id)
    end

    it "別カテゴリ商品(product.name)が表示されること" do
      within(".CategoryProducts__list") do
        expect(page).to have_content product.name
      end
    end

    it "Class CategoryProducts__list, 他の別カテゴリ商品(other_product.name)が表示されないこと" do
      within(".CategoryProducts__list") do
        expect(page).not_to have_content(other_product.name)
      end
    end

    it "Class CategoryProducts__list, 別カテゴリ商品(product.name)が表示されること" do
      visit category_path(other_taxon.id)
      within(".CategoryProducts__list") do
        expect(page).to have_content(product.name)
      end
    end

    it "Class CategoryProducts__list, 他の別カテゴリ商品の価格(other_product.display_price)が表示されないこと" do
      within(".CategoryProducts__list") do
        expect(page).not_to have_content other_product.display_price
      end
    end
  end

  describe "layouts/_header, ul Crass NavigationMenuList Test" do
    let!(:clothing) { create(:taxon, name: 'Clothing', parent: root) }
    let!(:caps)     { create(:taxon, name: 'Caps', parent: root) }
    let!(:bags)     { create(:taxon, name: 'Bags', parent: root) }
    let!(:mugs)     { create(:taxon, name: 'Mugs', parent: root) }

    before do
      visit category_path(clothing.id)
    end

    it "layouts/_header, ul Crass .NavigationMenuList, 最上位カテゴリ(Categories)が表示されないこと" do
      within(".NavigationMenuList") do
        expect(page).not_to have_content root.name
      end
    end

    it "layouts/_header, ul Crass .NavigationMenuList, 最上位カテゴリ(Categories)下のnameが表示されること" do
      within(".NavigationMenuList") do
        expect(page).to have_content clothing.name
        expect(page).to have_content caps.name
        expect(page).to have_content bags.name
        expect(page).to have_content mugs.name
      end
    end
  end
end

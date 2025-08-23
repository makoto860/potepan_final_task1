RSpec.describe "商品ページ", type: :system do
  let(:image) { create(:image) }
  let(:product) { create(:product, taxons: [taxon], name: 'product名') }
  let(:taxon) { create(:taxon, name: 'taxon名', parent: parent_taxon) }
  let(:parent_taxon) { create(:taxon, name: 'Clothing', id: 3) }

  before do
    driven_by :rack_test
    product.images << image
  end

  context "パンくずリストのテスト" do
    it "親カテゴリのリンクが表示され、クリックで遷移できること" do
      visit product_path(product.id)
      within('.Breadcrumb') do
        expect(page).to have_link('Clothing')
        click_on 'Clothing'
      end
      expect(current_path).to eq category_path(parent_taxon.id)
      puts page.html
    end

    it "taxonリンクがあること" do
      visit product_path(product.id)
      within('.Breadcrumb') do
        expect(page).to have_link(taxon.name)
        click_on taxon.name
      end
      expect(current_path).to eq category_path(taxon.id)
    end

    it "product名があること" do
      visit product_path(product.id)
      within('.Breadcrumb') do
        expect(page).to have_content(product.name)
      end
    end
  end
end

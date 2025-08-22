RSpec.describe "カテゴリーページ", type: :system do
  let(:product) { create(:product, name: 'productはtaxonに属している', taxons: [taxon]) }
  let(:parent_taxon) { create(:taxon, name: 'Clothing') }
  let(:taxon) { create(:taxon, name: 'taxonの名前', parent: parent_taxon) }

  before do
    driven_by :rack_test
  end

  context "パンくず" do
    it "taxonリンククリックで子カテゴリーに遷移する" do
      visit category_path(taxon.id)
      within('.Breadcrumb') do
        expect(page).to have_link(taxon.name)
        click_on taxon.name
      end
      expect(current_path).to eq category_path(taxon.id)
    end

    it 'ホーム画面に遷移されること' do
      visit category_path(parent_taxon.id)
      within('.Breadcrumb') do
        expect(page).to have_link('ホーム')
        click_on 'ホーム'
        expect(current_path).to eq root_path
      end
    end

    it 'taxon.parent.nameリンクがある親カテゴリー遷移' do
      visit category_path(parent_taxon.id)
      within('.Breadcrumb') do
        expect(page).to have_link('Clothing')
        click_on 'Clothing'
        expect(current_path).to eq category_path(parent_taxon.id)
      end
    end
  end
end

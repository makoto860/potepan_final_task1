RSpec.describe "カテゴリーページ", type: :system do
  let(:image) { create(:image) }
  let(:product) { create(:product, name: 'プロダクト', taxons: [taxon]) }
  let(:taxon) { create(:taxon, name: 'タクソン', parent: ancestors_taxon) }
  let(:ancestors_taxon) { create(:taxon) }

  before do
    driven_by :rack_test
    product.images << image
  end

  context "パンくずリスト" do
    it "taxon名のリンクがある" do
      visit category_path(taxon.id)
      within('.Breadcrumb') do
        expect(page).to have_link('タクソン')
      end
    end
  end
end

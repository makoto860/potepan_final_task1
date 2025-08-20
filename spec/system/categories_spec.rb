require 'rails_helper'

RSpec.describe "カテゴリーページ", type: :system do
  let(:product) { create(:product, name: 'productはtaxonに属している', taxons: [taxon]) }
  let(:parent_taxon) { create(:taxon, name: "Clothing") }
  let(:taxon) { create(:taxon, name: "タクソン名", parent: parent_taxon) }

  before do
    driven_by :rack_test
    visit category_path(parent_taxon.id)
  end

  it 'ヘッダーのホームを押すとホーム画面が表示されること' do
    click_on 'ホーム'
    expect(page).to have_current_path(root_path)
  end

  describe "パンくずリストのテスト" do
    context "ホーム/先頭がtaxon.parent.nameのとき" do

      before do
        visit category_path(parent_taxon.id)
      end

      it "taxon.parent.nameリンクがあること" do
        within('.Breadcrumb') do
          expect(page).to have_link('Clothing')
          click_on 'Clothing'
        end
      end

    end

    context "ホーム/先頭がtaxon.nameのとき" do

      before do
        visit category_path(taxon.id)
      end

      it "taxon.nameリンクがあること" do
        within('.Breadcrumb') do
          expect(page).to have_link(taxon.name)
          click_on taxon.name
        end
        expect(page).to have_current_path(category_path(taxon.id))
      end

    end
  end
end

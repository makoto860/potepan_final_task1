require 'rails_helper'

RSpec.describe "商品ページ", type: :system do
  let(:image) { create(:image) }
  let(:product) { create(:product, taxon_ids: taxon.id) }
  let(:taxon) { create(:taxon, name: 'taxon', parent: parent_taxon) }
  let(:parent_taxon) { create(:taxon, name: 'Clothing') }


  before do
    driven_by :rack_test
    product.images << image
    visit product_path(product.id)
  end

  describe "パンくずリストのテスト" do
    context "ホーム/先頭がtaxon.parent.nameのとき" do

      it "ここから　親カテゴリリンク（Clothing）" do

        within('.Breadcrumb') do
          puts page.html
          click_on 'Clothing'
        end
      end
    end
  end
end

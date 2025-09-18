require 'rails_helper'

RSpec.describe "Categories", type: :request do
  let(:taxonomy_root) { create(:taxon, name: 'ルート', parent: nil) }
  let(:other_parent_taxon) { create(:taxon, name: '別カテゴリー') }
  let(:child_taxon) { create(:taxon, name: '子カテゴリー', parent: other_parent_taxon) }
  let!(:other_product) { create(:product, name: '別カテゴリーの商品名', taxons: [other_parent_taxon]) }

  describe "別カテゴリーページのとき" do
    before do
      get category_path(other_parent_taxon.id)
    end
-
Categories 別カテゴリーページのとき 別カテゴリーの商品名が表示されること
     Failure/Error:
     # NoMethodError:
     #   undefined method `id' for an instance of ProductDecorator
     #   ./app/views/products/_product.html.erb:2
-
    it '別カテゴリーの商品名が表示されること' do
      expect(response.body).to include '別カテゴリーの商品名'
    end

    it '子カテゴリーが表示されないこと' do
      expect(response.body).not_to include(child_taxon.name)
    end

    it '別カテゴリーが表示されること' do
      expect(response.body).to include(other_parent_taxon.name)
    end
  end

  describe "子カテゴリーページのとき" do
    before do
      get category_path(child_taxon.id)
    end

    it "別カテゴリーの商品名が表示されないこと" do
      expect(response.body).not_to include '別カテゴリーの商品名'
    end

    it '別カテゴリーが表示されないこと' do
      expect(response.body).not_to include(other_parent_taxon.name)
    end

    it '子カテゴリーが表示されること' do
      expect(response.body).to include(child_taxon.name)
    end
  end
end

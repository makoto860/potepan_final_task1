require 'rails_helper'

RSpec.describe "Categories/show/:id", type: :request do
  let(:root_taxon) { create(:taxon, name: 'root', parent: nil) }
  let(:different_category) { create(:taxon, name: 'different') }
  let(:ancestor_category) { create(:taxon, parent: different_category) }
  let!(:other_product) { create(:product, taxons: [different_category]) }

  context "別カテゴリーページのとき" do
    before do
      get category_path(different_category.id)
    end

    it '別カテゴリーの商品名が含まれること' do
      expect(response.body).to include other_product.name
    end

    it '祖先カテゴリーが含まれないこと' do
      expect(response.body).not_to include(ancestor_category.name)
    end

    it '別カテゴリーが含まれること' do
      expect(response.body).to include(different_category.name)
    end
  end

  context "祖先カテゴリーページのとき" do
    before do
      get category_path(ancestor_category.id)
    end

    it "別カテゴリーの商品名が含まれないこと" do
      expect(response.body).not_to include other_product.name
    end

    it '別カテゴリーが含まれないこと' do
      expect(response.body).not_to include(different_category.name)
    end

    it '祖先カテゴリーが含まれること' do
      expect(response.body).to include(ancestor_category.name)
    end
  end
end

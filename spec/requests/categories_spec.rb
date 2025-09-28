require 'rails_helper'

RSpec.describe "Categories/show/:id", type: :request do
  let(:root_taxon) { create(:taxon, name: 'root', parent: nil) }
  let(:other_parent_taxon) { create(:taxon, name: 'other') }
  let(:child_taxon) { create(:taxon, parent: other_parent_taxon) }
  let!(:other_product) { create(:product, taxons: [other_parent_taxon]) }

  describe "other_parent_taxon,カテゴリーページのとき" do
    before do
      get category_path(other_parent_taxon.id)
    end

    it '別カテゴリーの商品名が含まれること' do
      expect(response.body).to include other_product.name
    end

    it '子カテゴリーが含まれないこと' do
      expect(response.body).not_to include(child_taxon.name)
    end

    it '別カテゴリーが含まれること' do
      expect(response.body).to include(other_parent_taxon.name)
    end
  end

  describe "child_taxon,カテゴリーページのとき" do
    before do
      get category_path(child_taxon.id)
    end

    it "別カテゴリーの商品名が含まれないこと" do
      expect(response.body).not_to include other_product.name
    end

    it '別カテゴリーが含まれないこと' do
      expect(response.body).not_to include(other_parent_taxon.name)
    end

    it '子カテゴリーが含まれること' do
      expect(response.body).to include(child_taxon.name)
    end
  end
end

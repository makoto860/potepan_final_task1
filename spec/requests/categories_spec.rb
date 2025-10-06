# spec/repuests/categories_spec.rb
require 'rails_helper'

RSpec.describe "リクエスト/カテゴリースペック, Categories/show/:id", type: :request do
  let(:root_taxon) { create(:taxon, name: 'root', parent: nil) }
  let(:other_parent_taxon) { create(:taxon) }
  let(:taxon) { create(:taxon, name: '子カテゴリ', parent: other_parent_taxon) }
  let!(:other_product) { create(:product, name: '別カテゴリーの商品名', taxons: [other_parent_taxon]) }

  context "別カテゴリーページのとき" do
    before do
      get category_path(other_parent_taxon.id)
    end

    it '別カテゴリーの商品名が含まれること' do
      expect(response.body).to include other_product.name
    end

    it '子カテゴリーが含まれないこと' do
      expect(response.body).not_to include(taxon.name)
    end

    it '別カテゴリーが含まれること' do
      expect(response.body).to include(other_parent_taxon.name)
    end
  end

  context "子カテゴリーページのとき" do
    before do
      get category_path(taxon.id)
    end

    it "別カテゴリーの商品名が含まれないこと" do
      expect(response.body).not_to include other_product.name
    end

    it '別カテゴリーが含まれないこと' do
      expect(response.body).not_to include(other_parent_taxon.name)
    end

    it '子カテゴリーが含まれること' do
      expect(response.body).to include(taxon.name)
    end
  end
end

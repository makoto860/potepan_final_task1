# spec/repuests/categories_spec.rb
require 'rails_helper'

RSpec.describe "Categories/show/:id", type: :request do
  let(:root_taxon) { create(:taxon, parent: nil) }
  let(:other_parent_taxon) { create(:taxon, parent: root_taxon) }
  let(:taxon) { create(:taxon, name: 'taxon') }
  let!(:product) { create(:product, taxons: [other_parent_taxon]) }

  context "when other_parent_taxon.id" do
    before do
      get category_path(other_parent_taxon.id)
    end

    it '別カテゴリーの商品名が含まれること' do
      expect(response.body).not_to include(product.name)
    end

    it 'taxon.nameが含まれないこと' do
      expect(response.body).not_to include(taxon.name)
    end

    it 'other_parent_taxon.nameが含まれること' do
      expect(response.body).to include(other_parent_taxon.name)
    end
  end

  context "when taxon.id" do
    before do
      get category_path(taxon.id)
    end

    it "product.nameが含まれないこと" do
      expect(response.body).not_to include product.name
    end

    it 'other_parent_taxon.nameが含まれないこと' do
      expect(response.body).not_to include(other_parent_taxon.name)
    end

    it 'taxon.nameが含まれること' do
      expect(response.body).to include(taxon.name)
    end
  end
end

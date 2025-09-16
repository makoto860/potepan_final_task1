require 'rails_helper'

RSpec.describe "Categories", type: :request do
  let(:image) { create(:image) }
  let(:taxonomy_root) { create(:taxon, name: 'ルート', parent: nil) }
  let(:parent_taxon) { create(:taxon, name: '親カテゴリー', parent: taxonomy_root) }
  let(:child_taxon) { create(:taxon, name: '子カテゴリー', parent: parent_taxon) }
  let!(:product) { create(:product, name: 'プロダクト名', taxons: [child_taxon]) }

  describe "子カテゴリーページのとき" do
    before do
      product.images << image
      get category_path(child_taxon.id)
    end

    it 'プロダクト名が含まれること' do
      expect(response.body).to include 'プロダクト名'
    end

    it 'カテゴリーAが含んでいること' do
      expect(response.body).to include(parent_taxon.name)
    end

    it 'カテゴリーBが含まれること' do
      expect(response.body).to include(child_taxon.name)
    end
  end

  describe "親カテゴリーページのとき" do
    before do
      product.images << image
      get category_path(parent_taxon.id)
    end

    it '子カテゴリーが含まれないこと' do
      expect(response.body).not_to include(child_taxon.name)
    end

    it 'カテゴリーAを含んでいること' do
      expect(response.body).to include(parent_taxon.name)
    end

    it 'プロダクト名が含まれること' do
      expect(response.body).to include(product.name)
    end
  end
end

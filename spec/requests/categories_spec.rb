require 'rails_helper'

RSpec.describe "Categories", type: :request do
  describe "GET /categories/:id" do
    let(:root_taxon) { create(:taxon, name: 'ルート', parent: nil) }
    let(:other_taxon) { create(:taxon, name: 'カテゴリーA', parent: root_taxon) }
    let(:taxon) { create(:taxon, name: 'カテゴリーB', parent: other_taxon) }
    let(:product) { create(:product, name: 'プロダクト名', taxons: [taxon]) }

    it 'プロダクト名が含まれないこと' do
      get category_path(other_taxon.id)
      expect(response.body).not_to include 'プロダクト名'
    end

    it 'カテゴリーBが含まれないこと' do
      get category_path(other_taxon.id)
      expect(response.body).not_to include 'カテゴリーB'
    end

    it 'カテゴリーAが含んでいること' do
      get category_path(taxon.id)
      expect(response.body).to include 'カテゴリーA'
    end

    it 'カテゴリーBを含んでいること' do
      get category_path(taxon.id)
      expect(response.body).to include 'カテゴリーB'
    end

    it 'カテゴリーAを含んでいること' do
      get category_path(other_taxon.id)
      expect(response.body).to include 'カテゴリーA'
    end
  end
end

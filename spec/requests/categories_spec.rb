# rspec/requests/categories_spec.rb
require 'rails_helper'

RSpec.describe "Categories", type: :request do
  let(:image) { create(:image) }
  let(:root_taxon) { create(:taxon, name: 'ルート', parent: nil) }
  let(:other_taxon) { create(:taxon, name: 'カテゴリーA', parent: root_taxon) }
  let(:taxon) { create(:taxon, name: 'カテゴリーB', parent: other_taxon) }
  let!(:product) { create(:product, name: 'プロダクト名', taxons: [taxon]) }

  describe "category_path(taxon.id)のとき" do
    before do
      product.images << image
      get category_path(taxon.id)
    end

    it 'プロダクト名が含まれること' do
      expect(response.body).to include 'プロダクト名'
    end

    it 'カテゴリーAが含んでいること' do
      expect(response.body).to include 'カテゴリーA'
    end

    it 'カテゴリーBが含まれること' do
      expect(response.body).to include 'カテゴリーB'
    end
  end

  describe "category_path(other_taxon.id)のとき" do
    before do
      product.images << image
      get category_path(other_taxon.id)
    end

    it 'カテゴリーAを含んでいること' do
      expect(response.body).to include 'カテゴリーA'
    end

    it 'カテゴリーBが含まれないこと' do
      expect(response.body).not_to include 'カテゴリーB'
    end

    it 'プロダクト名が含まれること' do
      expect(response.body).to include 'プロダクト名'
    end
  end
end

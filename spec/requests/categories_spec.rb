require 'rails_helper'

RSpec.describe "Categories", type: :request do
  describe "GET /categories/:id" do
    let(:taxon) { create(:taxon, name: '子カテゴリー') }
    let(:parent_taxon) { create(:taxon, name: 'Clothing') }
    let(:product) { create(:product, name: 'プロダクト名', taxon_ids: [taxon.id]) }

    it 'プロダクトが含まれないこと' do
      get category_path(parent_taxon.id)
      expect(response.body).not_to include product.name
    end

    it '子カテゴリーが含まれないこと' do
      get category_path(parent_taxon.id)
      expect(response.body).not_to include("子カテゴリー")
    end

    it '子カテゴリー名前が取得できていること' do
      get category_path(taxon.id)
      expect(response.body).to include("子カテゴリー")
    end

    it 'Clothingが取得できていること' do
      get category_path(parent_taxon.id)
      expect(response.body).to include("Clothing")
    end
  end
end

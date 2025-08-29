require 'rails_helper'

RSpec.describe "Categories", type: :request do
  describe "GET /categories/:id" do
    let(:taxon) { create(:taxon, name: 'タクソン名、where', parent: parent_taxon) }
    let(:parent_taxon) { create(:taxon, name: 'Clothing,ancetor') }
    let(:product) { create(:product, name: 'プロダクト名', taxon_ids: [taxon.id]) }

    it 'taxon名が取得できていること' do
      get category_path(taxon.id)
      expect(response.body).to include taxon.name
    end

    it '親カテゴリー名(Clothing)が取得できていること' do
      get category_path(parent_taxon.id)
      expect(response.body).to include parent_taxon.name
    end
  end
end

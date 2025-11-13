require 'rails_helper'

RSpec.describe Spree::Product, type: :model do
  describe 'Class RelatedProducts' do
    let(:taxon) { create(:taxon) }
    let(:product) { create(:product, taxons: [taxon]) }
    let!(:related_products) { create_list(:product, 4, taxons: [taxon]) }

    it 'view一緒に見られる商品の場所で関連商品が重複せずに商品が含まれるテスト' do
      expect(product.related_products.uniq.size).to eq(product.related_products.size)
    end
  end
end

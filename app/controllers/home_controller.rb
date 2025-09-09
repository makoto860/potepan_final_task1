class HomeController < ApplicationController
  TAXON_IMAGE_MAP = { 'Clothing' => 'cloth', 'Caps' => 'cap', 'Bags' => 'bag', 'Mugs' => 'tableware' }.freeze

  Category = Struct.new(:id, :name, :image)

  def index
    taxons = Spree::Taxon.where(name: TAXON_IMAGE_MAP.keys)
    @categories = taxons.map do |taxon|
      Category.new(taxon.id, taxon.name, taxon_image(taxon))
    end
  end

  private

  def taxon_image(taxon)
    TAXON_IMAGE_MAP[taxon.name]
  end
end

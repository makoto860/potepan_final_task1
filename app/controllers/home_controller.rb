class HomeController < ApplicationController
  TAXON_IMAGE_MAP = { 'Clothing' => 'cloth', 'Caps' => 'cap', 'Bags' => 'bag', 'Mugs' => 'tableware', }.freeze
  def index
    taxons = Spree::Taxon.where(name: TAXON_IMAGE_MAP.keys)
    @categories = taxons.map do |taxon|
      { name: taxon.name, image: taxon_image(taxon), url: category_path(taxon.id) }
      # または /t/#{taxon.permalink}
    end
  end

  private

  def taxon_image(taxon)
    TAXON_IMAGE_MAP[taxon.name]
  end
end

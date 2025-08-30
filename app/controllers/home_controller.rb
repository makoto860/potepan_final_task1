class HomeController < ApplicationController
  def index
    taxons = Spree::Taxon.where(name: ["Clothing", "Caps", "Bags", "Mugs"])
    @categories = taxons.map do |taxon|
      { name: taxon.name, image: taxon_image(taxon), url: category_path(taxon.id) }
    end
  end

  private
    def taxon_image(taxon)
      {
        'Clothing' => 'cloth',
        'Caps'     => 'cap',
        'Bags'     => 'bag',
        'Mugs'     => 'tableware'
      }[taxon.name]
    end
end

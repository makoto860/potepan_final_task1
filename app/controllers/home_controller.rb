class HomeController < ApplicationController
  def index
    @taxonomies = Spree::Taxonomy.includes(root: :children).where(name: 'Categories')
    if params[:id].present?
      @taxon = Spree::Taxon.find(params[:id])
    end
  end
end

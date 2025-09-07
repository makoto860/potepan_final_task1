module ApplicationHelper
  BASE_TITLE = "BIGBAG Store".freeze

  def full_title(page_title)
    if page_title.blank?
      BASE_TITLE
    else
      "#{page_title} - #{BASE_TITLE}"
    end
  end

  def breadcrumb_locals(taxon:, product_name: nil)
    { taxon: taxon, categories: taxon.self_and_ancestors.where.not(parent_id: nil), product_name: product_name }
  end
end

module ApplicationHelper
  def full_title(page_title)
    base_title = "BIGBAG Store"
    page_title = "Solidus T-Shirt"
    if page_title.blank?
      base_title
    else
      "#{page_title} - #{base_title}"
    end
  end
end

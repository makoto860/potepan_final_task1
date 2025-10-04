module ApplicationHelper
  BASE_TITLE = "BIGBAG Store".freeze

  TAXON_IMAGE_MAP = {
    'Clothing' => 'cloth',
    'Caps' => 'cap',
    'Bags' => 'bag',
    'Mugs' => 'tableware',
  }.freeze

  def full_title(page_title)
    if page_title.blank?
      BASE_TITLE
    else
      "#{page_title} - #{BASE_TITLE}"
    end
  end
  # ヘルパーは「**何を使うか（imageのファイル名）**」だけを提供し、「どう表示するか」はビューに任せるためimage_tag_taxon(taxon)削除

  def image_name_for_taxon(taxon)
    TAXON_IMAGE_MAP[taxon.name]
  end
end

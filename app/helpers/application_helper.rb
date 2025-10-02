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

  def image_tag_taxon(taxon)
    image_name = image_name_for_taxon(taxon)
    # そもそもTAXON_IMAGE_MAPのkeyに指定されている文字列以外のtaxon.nameが入ってくることが問題なので、データ取得側で修正してください
    # return "" if image_name.nil?
    image_tag("home/category/#{image_name}.jpg", { alt: taxon.name })
  end

  private

  def image_name_for_taxon(taxon)
    TAXON_IMAGE_MAP[taxon.name]
  end
end

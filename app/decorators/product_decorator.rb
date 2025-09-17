class ProductDecorator < SimpleDelegator
  def image_url(style = :product)
    images.first&.attachment&.url(style)
  end

  def has_image?
    images.any?
  end

  def image_tag_html(style = :product)
    return '' unless has_image?

    ActionController::Base.helpers.image_tag(
      image_url(style),
      class: 'CategoryProduct__image',
      alt: name
    )
  end
end

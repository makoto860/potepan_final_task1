class ProductDecorator < Draper::Decorator
  delegate_all

  def image_url(style: :product)
    images.first&.attachment&.url(style)
  end

  def image_tag_html(style: :product)
    return '' unless has_image?

    h.image_tag(
      image_url(style: style),
      class: 'CategoryProduct__image',
      alt: name
    )
  end

  private

  def has_image?
    images.any?
  end
end

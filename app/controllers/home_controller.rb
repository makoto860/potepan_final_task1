class HomeController < ApplicationController
  def index
    @categories = [
  { name: '服',    image: 'cloth.jpg',     url: '/categories/3' },
  { name: '帽子',  image: 'cap.jpg',       url: '/categories/4' },
  { name: 'バッグ', image: 'bag.jpg',       url: '/categories/5' },
  { name: 'マグ',  image: 'tableware.jpg', url: '/categories/6' },
]
  end
end

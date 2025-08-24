class HomeController < ApplicationController
  def index
    @categories = [
      {
        name: '服',
        image: '/assets/home/category/cloth.jpg',
        url: '/categories/3',
      },
      {
        name: '帽子',
        image: '/assets/home/category/cap.jpg',
        url: '/categories/4',
      },
      {
        name: 'バッグ',
        image: '/assets/home/category/bag.jpg',
        url: '/categories/5',
      },
      {
        name: 'マグ',
        image: '/assets/home/category/tableware.jpg',
        url: '/categories/6',
      },
    ]
  end
end

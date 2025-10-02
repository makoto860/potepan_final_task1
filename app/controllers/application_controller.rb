class ApplicationController < ActionController::Base
  before_action :load_all_taxons
  include ActiveStorage::SetCurrent
  # include Draper::ViewHelpers

  protect_from_forgery with: :exception

  unless Rails.env.development?
    rescue_from Exception,                      with: :_render_500
    rescue_from ActiveRecord::RecordNotFound,   with: :_render_404
    rescue_from ActionController::RoutingError, with: :_render_404
  end

  def routing_error
    raise ActionController::RoutingError, params[:path]
  end

  private

  # name: "Categories"のデータは必ず存在するので&と|| []は必要ありません。
  # テストが通らないために修正しているのであればテストデータ設計を見直してください
  def load_all_taxons
    @taxons = Spree::Taxon.find_by(name: "Categories").children
  end

  def _render_404(e: nil)
    logger.info "Rendering 404 with exception: #{e.message}" if e

    render "errors/404.html", status: :not_found, layout: "error"
  end

  def _render_500(e: nil)
    logger.error "Rendering 500 with exception: #{e.message}" if e

    render "errors/500.html", status: :internal_server_error, layout: "error"
  end
end

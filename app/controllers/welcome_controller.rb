class WelcomeController < ApplicationController
  include ActionView::Layouts
  include ActionController::Rendering
  def index
    html = render_to_string(
      template: 'welcome/index',
      layout: false
    )
    render json: html
  end
end
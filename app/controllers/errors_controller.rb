class ErrorsController < ActionController::Base
  include JsonRenderable

  # Rescue from Exception
  rescue_from Exception do |_exception|
    render_internal_server_error('サーバで問題が発生しています。お手数ですが、後ほど再度アクセスしてください。')
  end
  # Rescue from RoutingError
  rescue_from ActionController::RoutingError do |_exception|
    head :not_found
  end
  # Rescue from RecordNotFound
  rescue_from ActiveRecord::RecordNotFound do |_exception|
    render_not_found('指定のリソースが見つかりませんでした。')
  end

  def show
    exception = request.env['action_dispatch.exception']
    logger.debug(self) { exception }
    logger.debug(self) { exception.backtrace.join("\n") }
    raise exception
  end
end

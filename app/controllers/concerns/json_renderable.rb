module JsonRenderable
  extend ActiveSupport::Concern

  included do
    #
    # bad request のレスポンスを返す。
    #
    # @param [String] message メインのエラーメッセージ
    # @param [ActiveModel::Errors|Array<Hash>] errors 詳細なエラー情報の配列
    #
    def render_bad_request(message='Bad Request', errors=nil)
      render_error_json(message, errors, :bad_request)
    end

    #
    # unauthorized のレスポンスを返す。
    #
    # @param [String] message メインのエラーメッセージ
    # @param [ActiveModel::Errors|Array<Hash>] errors 詳細なエラー情報の配列
    #
    def render_unauthorized(message='Unauthorized', errors=nil)
      render_error_json(message, errors, :unauthorized)
    end

    #
    # unprocessable entityのレスポンスを返す。
    #
    # @param [String] message メインのエラーメッセージ
    # @param [ActiveModel::Errors|Array<Hash>] errors 詳細なエラー情報の配列
    #
    def render_unprocessable_request(message='Unprocessable Entity', errors=nil)
      render_error_json(message, errors, :unprocessable_entity)
    end

    #
    # エラーのレスポンスを返す。
    #
    # @param [String] message メインのエラーメッセージ
    # @param [ActiveModel::Errors|Array<Hash>] errors 詳細なエラー情報の配列
    # @param [Symbol] status ステータスコードを洗わずシンボル
    #
    def render_error_json(message, errors=nil, status=:internal_server_error)
      e = case errors
          when ActiveModel::Errors
            errors.to_hash(true).map { |a, ms| [a, ms.first] }.to_h
          when Array
            errors
          else
            []
          end
      render json: {
        success: false,
        message: message,
        errors: e
      }, status: status
    end

    #
    # 成功のレスポンスを返す。
    #
    def render_success_json(message='Success', response=nil, pagination=nil)
      json = {
        success: true,
        message: message,
        data: response
      }
      json[:pagination] = pagination if pagination
      render json: json, status: :ok
    end
  end
end
class HttpResponse
  attr_reader :success, :code, :message, :data, :errors, :meta

  def initialize(success:, code:, message:, data: nil, errors: nil, meta: nil)
    @success = success
    @code    = code
    @message = message
    @data    = data
    @errors  = errors
    @meta    = meta
  end

  def as_json(*)
    {
      success: success,
      code: code,
      message: message,
      data: data,
      meta: meta,
      errors: errors
    }.compact
  end

  def self.success(data: nil, message: "OK", status: :ok, meta: nil)
    new(
      success: true,
      code: Rack::Utils::SYMBOL_TO_STATUS_CODE[status],
      message: message,
      data: data,
      meta: meta
    )
  end

  def self.error(message: "Error", errors: nil, status: :unprocessable_entity)
    new(
      success: false,
      code: Rack::Utils::SYMBOL_TO_STATUS_CODE[status],
      message: message,
      errors: errors
    )
  end
end
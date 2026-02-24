class HttpResponse
  attr_reader :success, :code, :message, :data, :errors

  def initialize(success:, code:, message:, data: nil, errors: nil)
    @success = success
    @code = code
    @message = message
    @data = data
    @errors = errors
  end

  def as_json(*)
    {
      success: success,
      code: code,
      message: message,
      data: data,
      errors: errors
    }.compact
  end

  # Métodos tipo factory

  def self.success(data: nil, message: "OK", status: :ok)
    new(
      success: true,
      code: Rack::Utils::SYMBOL_TO_STATUS_CODE[status],
      message: message,
      data: data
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
module Myropay
  class MyropayError < StandardError
    attr_reader :http_status, :response

    def initialize(message = nil, http_status: nil, response: nil)
      super(message)
      @http_status = http_status
      @response = response
    end
  end

  # Raised before a request is even sent — e.g. no api_key configured,
  # or a required parameter (amount, email) is missing.
  class InvalidRequestError < MyropayError; end

  # Raised when the MyroPay API itself returns an error response.
  class APIError < MyropayError; end

  # Raised on a 401 — invalid or missing API key.
  class AuthenticationError < APIError; end
end

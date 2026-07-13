module Myropay
  module APIRequestor
    module_function

    def request(method, query: {}, body: nil, api_key: nil)
      key = api_key || Myropay.api_key
      if key.nil? || key.empty?
        raise InvalidRequestError, 'No API key provided. Set Myropay.api_key = "sk_test_..." before making ' \
          'a request, or pass api_key: directly to the call.'
      end

      uri = URI(Myropay::API_BASE)
      uri.query = URI.encode_www_form(query) unless query.empty?

      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = true
      http.read_timeout = 30

      req = case method
            when :get  then Net::HTTP::Get.new(uri)
            when :post then Net::HTTP::Post.new(uri)
            else raise ArgumentError, "Unsupported HTTP method: #{method}"
            end
      req['X-API-Key'] = key
      req['Content-Type'] = 'application/json'
      req.body = body.to_json if body

      begin
        res = http.request(req)
      rescue StandardError => e
        raise APIError, "Could not reach the MyroPay API: #{e.message}"
      end

      data =
        begin
          JSON.parse(res.body || '{}')
        rescue JSON::ParserError
          raise APIError.new('Invalid (non-JSON) response from the MyroPay API', http_status: res.code.to_i)
        end

      status = res.code.to_i
      if status == 401
        raise AuthenticationError.new(data['message'] || 'Invalid API key', http_status: status, response: data)
      end
      if status >= 400 || data['success'] == false
        raise APIError.new(data['message'] || 'MyroPay API request failed', http_status: status, response: data)
      end

      data
    end
  end
end

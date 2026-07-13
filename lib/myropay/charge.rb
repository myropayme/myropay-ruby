module Myropay
  # A charge — a MyroPay hosted checkout session — for a customer to pay.
  class Charge
    class << self
      # Create a charge.
      #
      # @param email [String] Customer email (required).
      # @param amount [Numeric] Amount in the currency's own whole units —
      #   e.g. 500000 = ₦500,000 for NGN — NOT subunits/kobo.
      # @param currency [String] Defaults to 'NGN'.
      # @param reference [String] Your own order reference (optional).
      # @param api_key [String] Overrides Myropay.api_key for this call only.
      # @return [Hash] The created charge, including 'checkout_url' to
      #   redirect the customer to.
      def create(email:, amount:, currency: 'NGN', reference: nil, description: nil,
                 success_url: nil, cancel_url: nil, metadata: nil, name: nil, api_key: nil)
        raise InvalidRequestError, 'amount is required' if amount.nil? || amount.to_f <= 0
        raise InvalidRequestError, 'email is required' if email.nil? || email.empty?

        body = {
          amount: amount,
          currency: currency,
          order_ref: reference,
          description: description,
          customer: { email: email, name: name },
          success_url: success_url,
          cancel_url: cancel_url,
          metadata: metadata,
        }
        res = APIRequestor.request(:post, query: { action: 'create' }, body: body, api_key: api_key)
        normalize(res)
      end

      # Retrieve a charge by id (the session_id returned from create()).
      def retrieve(id, api_key: nil)
        raise InvalidRequestError, 'id is required' if id.nil? || id.empty?
        res = APIRequestor.request(:get, query: { session_id: id }, api_key: api_key)
        normalize(res['session'] || res)
      end

      private

      def normalize(raw)
        raw['id'] = raw['session_id']
        raw
      end
    end
  end
end

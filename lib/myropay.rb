require 'net/http'
require 'json'
require 'uri'

require 'myropay/version'
require 'myropay/errors'
require 'myropay/api_requestor'
require 'myropay/charge'

# Official Ruby library for the MyroPay API.
#
#   require 'myropay'
#   Myropay.api_key = 'sk_test_...'
#
#   charge = Myropay::Charge.create(
#     email: 'customer@email.com',
#     amount: 500000,
#   )
module Myropay
  API_BASE = 'https://checkout.myropay.com/api/sessions.php'.freeze

  class << self
    attr_accessor :api_key
  end
end

# myropay-ruby

Official Ruby library for the [MyroPay](https://myropay.com) API. No dependencies beyond the standard library (`net/http`, `json`).

## Install

```
gem install myropay
```

Or add to your Gemfile:

```ruby
gem 'myropay'
```

## Usage

```ruby
require 'myropay'
Myropay.api_key = 'sk_test_...'

charge = Myropay::Charge.create(
  email: 'customer@email.com',
  amount: 500000,       # whole currency units — ₦500,000, not kobo
  currency: 'NGN',       # optional, defaults to NGN
  reference: 'ORD-1029', # optional, your own order id
)

redirect_to charge['checkout_url']
```

Retrieve a charge later:

```ruby
charge = Myropay::Charge.retrieve('cs_test_...')
if charge['status'] == 'completed'
  # fulfil the order
end
```

## Important

- Your API key (`sk_live_...` / `sk_test_...`) must **never** reach a browser — use this library from your own server only. Get your keys from the MyroPay business dashboard under **API & Apps**.
- Amounts are in the currency's own whole units (e.g. `500000` NGN = ₦500,000), not subunits like kobo or cents.
- For a client-side "Pay with MyroPay" button/modal that never needs your secret key, use the [Checkout SDK](https://dev.myropay.com#sdk) (`myropay.js`) instead — this gem is for server-side charge creation and verification.

## Errors

```ruby
begin
  Myropay::Charge.create(amount: 5000) # missing email
rescue Myropay::InvalidRequestError => e
  # missing/invalid parameters, no request was sent
rescue Myropay::APIError => e
  # the API itself returned an error
  puts "#{e.message} (HTTP #{e.http_status})"
end
```

## License

MIT

<!-- Start SDK Example Usage [usage] -->
```ruby
require 'esv_sdk'

Models = ::Esv::Models
s = ::Esv::Esv.new(
      api_key: '<YOUR_API_KEY_HERE>',
    )

req = Models::Operations::GetPassageHtmlRequest.new(
  query: 'John 1:1',
)

res = s.passages.get_html(request: req)

unless res.passage_response.nil?
  # handle response
end

```
<!-- End SDK Example Usage [usage] -->
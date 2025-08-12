# Passages
(*passages*)

## Overview

### Available Operations

* [get_html](#get_html) - Get Bible passage HTML
* [search](#search) - Search Bible passages
* [get_audio](#get_audio) - Get Bible passage audio
* [get_text](#get_text) - Get Bible passage text

## get_html

Returns Bible passage text with HTML formatting

Esv.org API Docs for `/v3/passages/html`
<https://api.esv.org/docs/passage-html/>

### Example Usage

<!-- UsageSnippet language="ruby" operationID="getPassageHtml" method="get" path="/passage/html/" -->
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

### Parameters

| Parameter                                                                                     | Type                                                                                          | Required                                                                                      | Description                                                                                   |
| --------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- |
| `request`                                                                                     | [Models::Operations::GetPassageHtmlRequest](../../models/operations/getpassagehtmlrequest.md) | :heavy_check_mark:                                                                            | The request object to use for the request.                                                    |

### Response

**[T.nilable(Models::Operations::GetPassageHtmlResponse)](../../models/operations/getpassagehtmlresponse.md)**

### Errors

| Error Type            | Status Code           | Content Type          |
| --------------------- | --------------------- | --------------------- |
| Models::Errors::Error | 400, 401              | application/json      |
| Errors::APIError      | 4XX, 5XX              | \*/\*                 |

## search

Returns search results for Bible passages based on the provided query

Esv.org API Docs for `/v3/passage/search`
<https://api.esv.org/docs/passage-search/>

### Example Usage

<!-- UsageSnippet language="ruby" operationID="searchPassages" method="get" path="/passage/search/" -->
```ruby
require 'esv_sdk'

Models = ::Esv::Models
s = ::Esv::Esv.new(
      api_key: '<YOUR_API_KEY_HERE>',
    )

res = s.passages.search(query: '<value>', page_size: 20, page: 1)

unless res.object.nil?
  # handle response
end

```

### Parameters

| Parameter                            | Type                                 | Required                             | Description                          |
| ------------------------------------ | ------------------------------------ | ------------------------------------ | ------------------------------------ |
| `query`                              | *::String*                           | :heavy_check_mark:                   | The text to search for               |
| `page_size`                          | *T.nilable(::Integer)*               | :heavy_minus_sign:                   | Number of results to return per page |
| `page`                               | *T.nilable(::Integer)*               | :heavy_minus_sign:                   | Page number to return                |

### Response

**[T.nilable(Models::Operations::SearchPassagesResponse)](../../models/operations/searchpassagesresponse.md)**

### Errors

| Error Type            | Status Code           | Content Type          |
| --------------------- | --------------------- | --------------------- |
| Models::Errors::Error | 400, 401              | application/json      |
| Errors::APIError      | 4XX, 5XX              | \*/\*                 |

## get_audio

Returns audio file for Bible passages based on the provided query

Esv.org API Docs for `/v3/passage/audio`
<https://api.esv.org/docs/passage-audio/>

### Example Usage

<!-- UsageSnippet language="ruby" operationID="getPassageAudio" method="get" path="/passage/audio/" -->
```ruby
require 'esv_sdk'

Models = ::Esv::Models
s = ::Esv::Esv.new(
      api_key: '<YOUR_API_KEY_HERE>',
    )

res = s.passages.get_audio(query: 'John 1:1')

unless res.bytes.nil?
  # handle response
end

```

### Parameters

| Parameter                                                 | Type                                                      | Required                                                  | Description                                               |
| --------------------------------------------------------- | --------------------------------------------------------- | --------------------------------------------------------- | --------------------------------------------------------- |
| `query`                                                   | *::String*                                                | :heavy_check_mark:                                        | Bible passage reference (e.g., "John 3:16" or "43011016") |

### Response

**[T.nilable(Models::Operations::GetPassageAudioResponse)](../../models/operations/getpassageaudioresponse.md)**

### Errors

| Error Type            | Status Code           | Content Type          |
| --------------------- | --------------------- | --------------------- |
| Models::Errors::Error | 400, 401              | application/json      |
| Errors::APIError      | 4XX, 5XX              | \*/\*                 |

## get_text

Returns Bible passage text based on the provided query parameters

Esv.org API Docs for `/v3/passages/text`
<https://api.esv.org/docs/passage-text/>

### Example Usage

<!-- UsageSnippet language="ruby" operationID="getPassageText" method="get" path="/passage/text/" -->
```ruby
require 'esv_sdk'

Models = ::Esv::Models
s = ::Esv::Esv.new(
      api_key: '<YOUR_API_KEY_HERE>',
    )

req = Models::Operations::GetPassageTextRequest.new(
  query: 'John 1:1',
)

res = s.passages.get_text(request: req)

unless res.passage_response.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                     | Type                                                                                          | Required                                                                                      | Description                                                                                   |
| --------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- |
| `request`                                                                                     | [Models::Operations::GetPassageTextRequest](../../models/operations/getpassagetextrequest.md) | :heavy_check_mark:                                                                            | The request object to use for the request.                                                    |

### Response

**[T.nilable(Models::Operations::GetPassageTextResponse)](../../models/operations/getpassagetextresponse.md)**

### Errors

| Error Type            | Status Code           | Content Type          |
| --------------------- | --------------------- | --------------------- |
| Models::Errors::Error | 400, 401              | application/json      |
| Errors::APIError      | 4XX, 5XX              | \*/\*                 |
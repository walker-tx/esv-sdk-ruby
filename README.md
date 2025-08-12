# esv-sdk

Developer-friendly & type-safe Ruby SDK specifically catered to leverage *esv-sdk* API.

<div align="left">
    <a href="https://www.speakeasy.com/?utm_source=esv-sdk&utm_campaign=ruby"><img src="https://custom-icon-badges.demolab.com/badge/-Built%20By%20Speakeasy-212015?style=for-the-badge&logoColor=FBE331&logo=speakeasy&labelColor=545454" /></a>
    <a href="https://opensource.org/licenses/MIT">
        <img src="https://img.shields.io/badge/License-MIT-blue.svg" style="width: 100px; height: 28px;" />
    </a>
</div>


<br /><br />
> [!IMPORTANT]
> This SDK is not yet ready for production use. To complete setup please follow the steps outlined in your [workspace](https://app.speakeasy.com/org/walker/esv). Delete this section before > publishing to a package manager.

<!-- Start Summary [summary] -->
## Summary

ESV.org API: A convenient way to fetch content from ESV.org.

The ESV API provides access to the ESV text, with a customizable presentation in  multiple formats. 

For more information about the API: [ESV API Website](https://api.esv.org/)
<!-- End Summary [summary] -->

<!-- Start Table of Contents [toc] -->
## Table of Contents
<!-- $toc-max-depth=2 -->
* [esv-sdk](#esv-sdk)
  * [SDK Installation](#sdk-installation)
  * [SDK Example Usage](#sdk-example-usage)
  * [Authentication](#authentication)
  * [Available Resources and Operations](#available-resources-and-operations)
  * [Error Handling](#error-handling)
  * [Server Selection](#server-selection)
* [Development](#development)
  * [Maturity](#maturity)
  * [Contributions](#contributions)

<!-- End Table of Contents [toc] -->

<!-- Start SDK Installation [installation] -->
## SDK Installation

The SDK can be installed using [RubyGems](https://rubygems.org/):

```bash
gem install specific_install
gem specific_install  
```
<!-- End SDK Installation [installation] -->

<!-- Start SDK Example Usage [usage] -->
## SDK Example Usage

### Example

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

<!-- Start Authentication [security] -->
## Authentication

### Per-Client Security Schemes

This SDK supports the following security scheme globally:

| Name      | Type   | Scheme  |
| --------- | ------ | ------- |
| `api_key` | apiKey | API key |

To authenticate with the API the `api_key` parameter must be set when initializing the SDK client instance. For example:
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
<!-- End Authentication [security] -->

<!-- Start Available Resources and Operations [operations] -->
## Available Resources and Operations

<details open>
<summary>Available methods</summary>


### [passages](docs/sdks/passages/README.md)

* [get_html](docs/sdks/passages/README.md#get_html) - Get Bible passage HTML
* [search](docs/sdks/passages/README.md#search) - Search Bible passages
* [get_audio](docs/sdks/passages/README.md#get_audio) - Get Bible passage audio
* [get_text](docs/sdks/passages/README.md#get_text) - Get Bible passage text

</details>
<!-- End Available Resources and Operations [operations] -->

<!-- Start Error Handling [errors] -->
## Error Handling

Handling errors in this SDK should largely match your expectations. All operations return a response object or raise an error.

By default an API error will raise a `Errors::APIError`, which has the following properties:

| Property       | Type                                    | Description           |
|----------------|-----------------------------------------|-----------------------|
| `message`     | *string*                                 | The error message     |
| `status_code`  | *int*                                   | The HTTP status code  |
| `raw_response` | *Faraday::Response*                     | The raw HTTP response |
| `body`        | *string*                                 | The response content  |

When custom error responses are specified for an operation, the SDK may also throw their associated exception. You can refer to respective *Errors* tables in SDK docs for more details on possible exception types for each operation. For example, the `get_html` method throws the following exceptions:

| Error Type            | Status Code | Content Type     |
| --------------------- | ----------- | ---------------- |
| Models::Errors::Error | 400, 401    | application/json |
| Errors::APIError      | 4XX, 5XX    | \*/\*            |

### Example

```ruby
require 'esv_sdk'

Models = ::Esv::Models
s = ::Esv::Esv.new(
      api_key: '<YOUR_API_KEY_HERE>',
    )

begin
    req = Models::Operations::GetPassageHtmlRequest.new(
      query: 'John 1:1',
    )

    res = s.passages.get_html(request: req)

    unless res.passage_response.nil?
      # handle response
    end
rescue Models::Errors::Error => e
  # handle $e->$container data
  throw $e;
rescue Errors::APIError => e
  # handle default exception
  raise e
end

```
<!-- End Error Handling [errors] -->

<!-- Start Server Selection [server] -->
## Server Selection

### Override Server URL Per-Client

The default server can be overridden globally by passing a URL to the `server_url (String)` optional parameter when initializing the SDK client instance. For example:
```ruby
require 'esv_sdk'

Models = ::Esv::Models
s = ::Esv::Esv.new(
      server_url: 'https://api.esv.org/v3/',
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
<!-- End Server Selection [server] -->

<!-- Placeholder for Future Speakeasy SDK Sections -->

# Development

## Maturity

This SDK is in beta, and there may be breaking changes between versions without a major version update. Therefore, we recommend pinning usage
to a specific package version. This way, you can install the same version each time without breaking changes unless you are intentionally
looking for the latest version.

## Contributions

While we value open-source contributions to this SDK, this library is generated programmatically. Any manual changes added to internal files will be overwritten on the next generation. 
We look forward to hearing your feedback. Feel free to open a PR or an issue with a proof of concept and we'll do our best to include it in a future release. 

### SDK Created by [Speakeasy](https://www.speakeasy.com/?utm_source=esv-sdk&utm_campaign=ruby)

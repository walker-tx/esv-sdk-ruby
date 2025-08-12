# Error


## Fields

| Field                                                                       | Type                                                                        | Required                                                                    | Description                                                                 |
| --------------------------------------------------------------------------- | --------------------------------------------------------------------------- | --------------------------------------------------------------------------- | --------------------------------------------------------------------------- |
| `code`                                                                      | *::String*                                                                  | :heavy_check_mark:                                                          | N/A                                                                         |
| `message`                                                                   | *::String*                                                                  | :heavy_check_mark:                                                          | N/A                                                                         |
| `details`                                                                   | T::Hash[Symbol, *::Object*]                                                 | :heavy_minus_sign:                                                          | N/A                                                                         |
| `raw_response`                                                              | [Faraday::Response](https://www.rubydoc.info/gems/faraday/Faraday/Response) | :heavy_minus_sign:                                                          | Raw HTTP response; suitable for custom response parsing                     |
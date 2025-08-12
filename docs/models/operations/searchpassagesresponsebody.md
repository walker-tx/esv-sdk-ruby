# SearchPassagesResponseBody

Successful response


## Fields

| Field                                                                     | Type                                                                      | Required                                                                  | Description                                                               |
| ------------------------------------------------------------------------- | ------------------------------------------------------------------------- | ------------------------------------------------------------------------- | ------------------------------------------------------------------------- |
| `page`                                                                    | *T.nilable(::Integer)*                                                    | :heavy_minus_sign:                                                        | Current page number                                                       |
| `total_pages`                                                             | *T.nilable(::Integer)*                                                    | :heavy_minus_sign:                                                        | Total number of pages                                                     |
| `total_results`                                                           | *T.nilable(::Integer)*                                                    | :heavy_minus_sign:                                                        | Total number of results                                                   |
| `results`                                                                 | T::Array<[Models::Operations::Result](../../models/operations/result.md)> | :heavy_minus_sign:                                                        | N/A                                                                       |
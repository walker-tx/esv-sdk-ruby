# SearchPassagesRequest


## Fields

| Field                                | Type                                 | Required                             | Description                          |
| ------------------------------------ | ------------------------------------ | ------------------------------------ | ------------------------------------ |
| `query`                              | *::String*                           | :heavy_check_mark:                   | The text to search for               |
| `page_size`                          | *T.nilable(::Integer)*               | :heavy_minus_sign:                   | Number of results to return per page |
| `page`                               | *T.nilable(::Integer)*               | :heavy_minus_sign:                   | Page number to return                |
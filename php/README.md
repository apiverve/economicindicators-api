# US Economic Indicators API - PHP Package

US Economic Indicators is an economic indicators API for the monthly US Census Bureau releases: retail sales, housing starts, building permits, new home sales, construction spending, durable goods orders and business inventories. Every plan gets the latest value and period for each indicator; paid plans add the previous value, month-over-month and year-over-year change, and two years of history with history=true.

## Installation

Install via Composer:

```bash
composer require apiverve/economicindicators
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Economicindicators\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'indicator' => 'housingstarts',
    'history' => true
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Economicindicators\Client;
use APIVerve\Economicindicators\Exceptions\APIException;
use APIVerve\Economicindicators\Exceptions\ValidationException;

try {
    $response = $client->execute(['indicator' => 'housingstarts', 'history' => true]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "count": 1,
    "indicators": [
      {
        "id": "housingstarts",
        "name": "Housing starts",
        "unit": "thousands of units, annual rate",
        "period": "2026-10",
        "value": 1309,
        "previousValue": 1191,
        "change": 118,
        "changePercent": 9.9,
        "yearAgoValue": 1273,
        "yearOverYearPercent": 2.8,
        "history": [
          {
            "period": "2026-10",
            "value": 1309
          },
          {
            "period": "2026-09",
            "value": 1191
          },
          {
            "period": "2026-08",
            "value": 1280
          }
        ]
      }
    ],
    "updatedAt": "2026-12-09T20:12:33.327Z"
  }
}
```

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/economicindicators?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/economicindicators?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/economicindicators?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).

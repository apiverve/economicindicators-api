# US Economic Indicators API - Ruby Gem

US Economic Indicators is an economic indicators API for the monthly US Census Bureau releases: retail sales, housing starts, building permits, new home sales, construction spending, durable goods orders and business inventories. Every plan gets the latest value and period for each indicator; paid plans add the previous value, month-over-month and year-over-year change, and two years of history with history=true.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_economicindicators'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_economicindicators
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_economicindicators'

# Initialize the client
client = APIVerve::Economicindicators::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  indicator: "housingstarts",
  history: true
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ indicator: "housingstarts", history: true })
  puts response["data"]
rescue APIVerve::Economicindicators::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Economicindicators::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Economicindicators::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/economicindicators?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/economicindicators?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/economicindicators?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).

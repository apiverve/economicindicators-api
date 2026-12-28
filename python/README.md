US Economic Indicators API
============

US Economic Indicators is an economic indicators API for the monthly US Census Bureau releases: retail sales, housing starts, building permits, new home sales, construction spending, durable goods orders and business inventories. Every plan gets the latest value and period for each indicator; paid plans add the previous value, month-over-month and year-over-year change, and two years of history with history=true.


[![PyPI version](https://img.shields.io/pypi/v/apiverve-useconomicindicators.svg)](https://pypi.org/project/apiverve-useconomicindicators/)

This is a Python wrapper for the [US Economic Indicators API](https://apiverve.com/marketplace/economicindicators?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Installation

Using `pip`:

```bash
pip install apiverve-useconomicindicators
```

Using `pip3`:

```bash
pip3 install apiverve-useconomicindicators
```

---

## Configuration

Before using the US Economic Indicators API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```python
from apiverve_useconomicindicators.apiClient import EconomicindicatorsAPIClient

# Initialize the client with your APIVerve API key
api = EconomicindicatorsAPIClient("[YOUR_API_KEY]")

query = {
    "indicator": "housingstarts",
    "history": true
}

try:
    # Make the API call
    result = api.execute(query)

    # Print the result
    print(result)
except Exception as e:
    print(f"Error: {e}")
```

---

## Usage

The US Economic Indicators API documentation is found here: [https://docs.apiverve.com/ref/economicindicators](https://docs.apiverve.com/ref/economicindicators?utm_source=pypi&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```python
# Import the client module
from apiverve_useconomicindicators.apiClient import EconomicindicatorsAPIClient

# Initialize the client with your APIVerve API key
api = EconomicindicatorsAPIClient("[YOUR_API_KEY]")
```

---

## Perform Request

Using the API client, you can perform requests to the API.

###### Define Query

```python
query = {
    "indicator": "housingstarts",
    "history": true
}
```

###### Simple Request

```python
# Make a request to the API
result = api.execute(query)

# Print the result
print(result)
```

###### Example Response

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

---

## Error Handling

The API client provides comprehensive error handling through the `EconomicindicatorsAPIClientError` exception. Here are some examples:

### Basic Error Handling

```python
from apiverve_useconomicindicators.apiClient import EconomicindicatorsAPIClient, EconomicindicatorsAPIClientError

api = EconomicindicatorsAPIClient("[YOUR_API_KEY]")

query = {
    "indicator": "housingstarts",
    "history": true
}

try:
    result = api.execute(query)
    print("Success!")
    print(result)
except EconomicindicatorsAPIClientError as e:
    print(f"API Error: {e.message}")
    if e.status_code:
        print(f"Status Code: {e.status_code}")
    if e.response:
        print(f"Response: {e.response}")
```

### Handling Specific Error Types

```python
from apiverve_useconomicindicators.apiClient import EconomicindicatorsAPIClient, EconomicindicatorsAPIClientError

api = EconomicindicatorsAPIClient("[YOUR_API_KEY]")

query = {
    "indicator": "housingstarts",
    "history": true
}

try:
    result = api.execute(query)

    # Check for successful response
    if result.get('status') == 'success':
        print("Request successful!")
        print(result.get('data'))
    else:
        print(f"API returned an error: {result.get('error')}")

except EconomicindicatorsAPIClientError as e:
    # Handle API client errors
    if e.status_code == 401:
        print("Unauthorized: Invalid API key")
    elif e.status_code == 429:
        print("Rate limit exceeded")
    elif e.status_code >= 500:
        print("Server error - please try again later")
    else:
        print(f"API error: {e.message}")
except Exception as e:
    # Handle unexpected errors
    print(f"Unexpected error: {str(e)}")
```

### Using Context Manager (Recommended)

The client supports the context manager protocol for automatic resource cleanup:

```python
from apiverve_useconomicindicators.apiClient import EconomicindicatorsAPIClient, EconomicindicatorsAPIClientError

query = {
    "indicator": "housingstarts",
    "history": true
}

# Using context manager ensures proper cleanup
with EconomicindicatorsAPIClient("[YOUR_API_KEY]") as api:
    try:
        result = api.execute(query)
        print(result)
    except EconomicindicatorsAPIClientError as e:
        print(f"Error: {e.message}")
# Session is automatically closed here
```

---

## Advanced Features

### Debug Mode

Enable debug logging to see detailed request and response information:

```python
from apiverve_useconomicindicators.apiClient import EconomicindicatorsAPIClient

# Enable debug mode
api = EconomicindicatorsAPIClient("[YOUR_API_KEY]", debug=True)

query = {
    "indicator": "housingstarts",
    "history": true
}

# Debug information will be printed to console
result = api.execute(query)
```

### Manual Session Management

If you need to manually manage the session lifecycle:

```python
from apiverve_useconomicindicators.apiClient import EconomicindicatorsAPIClient

api = EconomicindicatorsAPIClient("[YOUR_API_KEY]")

query = {
    "indicator": "housingstarts",
    "history": true
}

try:
    result = api.execute(query)
    print(result)
finally:
    # Manually close the session when done
    api.close()
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=pypi&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=pypi&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

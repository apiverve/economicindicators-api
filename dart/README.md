# US Economic Indicators API - Dart/Flutter Client

US Economic Indicators is an economic indicators API for the monthly US Census Bureau releases: retail sales, housing starts, building permits, new home sales, construction spending, durable goods orders and business inventories. Every plan gets the latest value and period for each indicator; paid plans add the previous value, month-over-month and year-over-year change, and two years of history with history=true.

[![pub package](https://img.shields.io/pub/v/apiverve_economicindicators.svg)](https://pub.dev/packages/apiverve_economicindicators)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [US Economic Indicators API](https://apiverve.com/marketplace/economicindicators?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_economicindicators: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_economicindicators/apiverve_economicindicators.dart';

void main() async {
  final client = EconomicindicatorsClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'indicator': 'housingstarts',
      'history': true
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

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

## API Reference

- **API Home:** [US Economic Indicators API](https://apiverve.com/marketplace/economicindicators?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/economicindicators](https://docs.apiverve.com/ref/economicindicators?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)

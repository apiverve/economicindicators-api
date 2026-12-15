# [US Economic Indicators API](https://apiverve.com/marketplace/economicindicators?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

US Economic Indicators is an economic indicators API for the monthly US Census Bureau releases: retail sales, housing starts, building permits, new home sales, construction spending, durable goods orders and business inventories. Every plan gets the latest value and period for each indicator; paid plans add the previous value, month-over-month and year-over-year change, and two years of history with history&#x3D;true.

The US Economic Indicators API provides a simple, reliable way to integrate us economic indicators functionality into your applications. Built for developers who need production-ready us economic indicators capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/economicindicators?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/economicindicators?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/economicindicators)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.USEconomicIndicators)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-economicindicators/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_economicindicators)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/economicindicators)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_economicindicators)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callUSEconomicIndicatorsAPI() {
    try {
        const params = new URLSearchParams({
            indicator: 'housingstarts'
        });

        const response = await fetch(`https://api.apiverve.com/v1/economicindicators?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callUSEconomicIndicatorsAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/economicindicators?indicator=housingstarts" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/economicindicators
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/economicindicators) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.USEconomicIndicators
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.USEconomicIndicators) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-economicindicators
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-economicindicators/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_economicindicators
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_economicindicators) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/economicindicators
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/economicindicators) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_economicindicators
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_economicindicators) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:economicindicators-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/economicindicators-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [US Economic Indicators API](https://apiverve.com/marketplace/economicindicators?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/economicindicators](https://docs.apiverve.com/ref/economicindicators)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The US Economic Indicators API is commonly used for:

- **Web Applications** - Add us economic indicators features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with us economic indicators capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the US Economic Indicators API:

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

## Support & Community

- 🏠 **API Home**: [US Economic Indicators API](https://apiverve.com/marketplace/economicindicators?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.

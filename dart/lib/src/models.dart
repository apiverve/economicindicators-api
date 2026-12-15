/// Response models for the US Economic Indicators API.

/// API Response wrapper.
class EconomicindicatorsResponse {
  final String status;
  final dynamic error;
  final EconomicindicatorsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  EconomicindicatorsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory EconomicindicatorsResponse.fromJson(Map<String, dynamic> json) => EconomicindicatorsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? EconomicindicatorsData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the US Economic Indicators API.

class EconomicindicatorsData {
  num? count;
  List<EconomicindicatorsDataIndicatorsItem>? indicators;
  String? updatedAt;

  EconomicindicatorsData({
    this.count,
    this.indicators,
    this.updatedAt,
  });

  factory EconomicindicatorsData.fromJson(Map<String, dynamic> json) => EconomicindicatorsData(
      count: json['count'],
      indicators: (json['indicators'] as List?)?.map((e) => EconomicindicatorsDataIndicatorsItem.fromJson(e)).toList(),
      updatedAt: json['updatedAt'],
    );
}

class EconomicindicatorsDataIndicatorsItem {
  String? id;
  String? name;
  String? unit;
  String? period;
  num? value;
  num? previousValue;
  num? change;
  num? changePercent;
  num? yearAgoValue;
  num? yearOverYearPercent;
  List<EconomicindicatorsDataIndicatorsItemHistoryItem>? history;

  EconomicindicatorsDataIndicatorsItem({
    this.id,
    this.name,
    this.unit,
    this.period,
    this.value,
    this.previousValue,
    this.change,
    this.changePercent,
    this.yearAgoValue,
    this.yearOverYearPercent,
    this.history,
  });

  factory EconomicindicatorsDataIndicatorsItem.fromJson(Map<String, dynamic> json) => EconomicindicatorsDataIndicatorsItem(
      id: json['id'],
      name: json['name'],
      unit: json['unit'],
      period: json['period'],
      value: json['value'],
      previousValue: json['previousValue'],
      change: json['change'],
      changePercent: json['changePercent'],
      yearAgoValue: json['yearAgoValue'],
      yearOverYearPercent: json['yearOverYearPercent'],
      history: (json['history'] as List?)?.map((e) => EconomicindicatorsDataIndicatorsItemHistoryItem.fromJson(e)).toList(),
    );
}

class EconomicindicatorsDataIndicatorsItemHistoryItem {
  String? period;
  num? value;

  EconomicindicatorsDataIndicatorsItemHistoryItem({
    this.period,
    this.value,
  });

  factory EconomicindicatorsDataIndicatorsItemHistoryItem.fromJson(Map<String, dynamic> json) => EconomicindicatorsDataIndicatorsItemHistoryItem(
      period: json['period'],
      value: json['value'],
    );
}

class EconomicindicatorsRequest {
  String? indicator;
  bool? history;

  EconomicindicatorsRequest({
    this.indicator,
    this.history,
  });

  Map<String, dynamic> toJson() => {
      if (indicator != null) 'indicator': indicator,
      if (history != null) 'history': history,
    };
}

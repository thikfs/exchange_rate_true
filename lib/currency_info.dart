class CurrencyList {

  Map<String, double> data;

  CurrencyList({
    required this.data,
  });

  factory CurrencyList.fromJson(Map<String, dynamic> json) => CurrencyList(
    data: Map.from(json["data"]).map((k, v) => MapEntry<String, double>(k, v?.toDouble())),
  );

  Map<String, dynamic> toJson() => {
    "data": Map.from(data).map((k, v) => MapEntry<String, dynamic>(k, v)),
  };
}
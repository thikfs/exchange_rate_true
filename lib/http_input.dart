import 'dart:convert';

import 'package:http/http.dart' as http;

import 'currency_info.dart';

Future<CurrencyList> fetchCurrencyList() async {
  final response = await http.get(
    Uri.parse('https://api.freecurrencyapi.com/v1/latest'),
        headers: {'apikey' : 'fca_live_Kh0g7rjEePaX2apOXQ1dLlHuD4f4Mbyr4vCXR5fR'}
  );
  if (response.statusCode == 200) {

    return CurrencyList.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  } else {

    throw Exception('Failed to load');
  }
}


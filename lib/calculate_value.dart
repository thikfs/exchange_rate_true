import 'currency_info.dart';


double? searchList(String currency, Map<String, double> rates)
{
  return rates[currency];
}

double? calculateValue(double? ogRate, double? twoBeRate,double? amount)
{
  double? usAmount = amount!/ogRate!;
  return usAmount*twoBeRate!;
}
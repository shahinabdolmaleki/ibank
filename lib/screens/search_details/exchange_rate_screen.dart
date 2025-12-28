import 'package:flutter/material.dart';
import 'package:country_flags/country_flags.dart';
import '../../utils/app_strings.dart';

class ExchangeRateScreen extends StatelessWidget {
  const ExchangeRateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Theme.of(context).iconTheme.color, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(strings['exchange_rate']!, style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(strings['country']!, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    Text(strings['buy']!, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 30),
                    Text(strings['sell']!, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                  ],
                )
              ],
            ),
            const SizedBox(height: 10),
            const Divider(),

            Expanded(
              child: ListView(
                children: [
                  ExchangeItem(country: "Vietnam", countryCode: "VN", buy: "1.403", sell: "1.746", textColor: textColor),
                  ExchangeItem(country: "Nicaragua", countryCode: "NI", buy: "9.123", sell: "12.09", textColor: textColor),
                  ExchangeItem(country: "Korea", countryCode: "KR", buy: "3.704", sell: "5.151", textColor: textColor),
                  ExchangeItem(country: "Russia", countryCode: "RU", buy: "116.0", sell: "144.4", textColor: textColor),
                  ExchangeItem(country: "China", countryCode: "CN", buy: "1.725", sell: "2.234", textColor: textColor),
                  ExchangeItem(country: "Portugal", countryCode: "PT", buy: "1.403", sell: "1.746", textColor: textColor),
                  ExchangeItem(country: "USA", countryCode: "US", buy: "1.000", sell: "1.010", textColor: textColor),
                  ExchangeItem(country: "Iran", countryCode: "IR", buy: "50.00", sell: "51.00", textColor: textColor),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ExchangeItem extends StatelessWidget {
  final String country;
  final String countryCode;
  final String buy;
  final String sell;
  final Color? textColor;

  const ExchangeItem({
    super.key, 
    required this.country, 
    required this.countryCode, 
    required this.buy, 
    required this.sell,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12, width: 0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: SizedBox(
                  width: 30,
                  height: 20,
                  child: CountryFlag.fromCountryCode(countryCode),
                ),
              ),
              const SizedBox(width: 15),
              Text(country, style: TextStyle(fontWeight: FontWeight.w500, color: textColor)),
            ],
          ),
          Row(
            children: [
              Text(buy, style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
              const SizedBox(width: 30),
              Text(sell, style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
            ],
          )
        ],
      ),
    );
  }
}
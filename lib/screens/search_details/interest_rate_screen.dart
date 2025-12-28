import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../utils/app_strings.dart';

class InterestRateScreen extends StatelessWidget {
  const InterestRateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;
    final cardColor = Theme.of(context).cardColor;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Theme.of(context).iconTheme.color, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(strings['interest']!, style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(strings['interest_kind']!, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    Text(strings['deposit']!, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 20),
                    Text(strings['rate']!, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                  ],
                )
              ],
            ),
            const SizedBox(height: 10),
            const Divider(),
            
            // List
            Expanded(
              child: ListView(
                children: [
                  InterestItem(title: strings['individual']!, deposit: "1m", rate: "4.50%", textColor: textColor),
                  InterestItem(title: strings['corporate']!, deposit: "2m", rate: "5.50%", textColor: textColor),
                  InterestItem(title: strings['individual']!, deposit: "1m", rate: "4.50%", textColor: textColor),
                  InterestItem(title: strings['corporate']!, deposit: "6m", rate: "2.50%", textColor: textColor),
                  InterestItem(title: strings['individual']!, deposit: "1m", rate: "4.50%", textColor: textColor),
                  InterestItem(title: strings['corporate']!, deposit: "8m", rate: "6.50%", textColor: textColor),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class InterestItem extends StatelessWidget {
  final String title;
  final String deposit;
  final String rate;
  final Color? textColor;

  const InterestItem({super.key, required this.title, required this.deposit, required this.rate, required this.textColor});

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
          Text(title, style: TextStyle(fontWeight: FontWeight.w500, color: textColor)),
          Row(
            children: [
              Text(deposit, style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
              const SizedBox(width: 30),
              Text(rate, style: const TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hiraan/utils/constant_app.dart';
import '../../model/transaction.dart';

class DetailPage extends StatelessWidget {
  final Transaction transaction;

  const DetailPage({super.key, required this.transaction});

  Widget buildSection(String title, List<String> items, BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: ConstantApp.getTextStyle(
                context: context, fontWeight: FontWeight.bold, size: 8)),
        ...items
            .map((e) => Text(
                  "• $e",
                 // textAlign: TextAlign.right,
                  style: ConstantApp.getTextStyle(context: context, size: 7),
                ))
            .toList(),
        const SizedBox(height: 12),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(transaction.title,
        style: ConstantApp.getTextStyle(
          context: context, fontWeight: FontWeight.bold,color: Colors.white ,size: 8),)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildSection("Required documents:".tr, transaction.documents, context),
              buildSection("Steps:".tr, transaction.steps, context),
              buildSection("Prices:".tr, transaction.price, context),
              if (transaction.note.isNotEmpty)
                Column(
                  children: [
                    Text("${"note:".tr}${transaction.note}",
                        style: const TextStyle(color: Colors.orange)),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              buildSection("Additional notes:".tr, transaction.extra, context),
              const SizedBox(
                height: 10,
              ),
              Text("Message Details".tr,
                  style: const TextStyle(color: Colors.orange)),
            ],
          ),
        ),
      ),
    );
  }
}

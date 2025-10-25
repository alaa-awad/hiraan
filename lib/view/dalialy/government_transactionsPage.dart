import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:get/get.dart';
import '../../model/transaction.dart';
import '../../utils/constant_app.dart';
import 'detail_page.dart';

class GovernmentTransactionsPage extends StatefulWidget {
  const GovernmentTransactionsPage({super.key});

  @override
  State<GovernmentTransactionsPage> createState() => _GovernmentTransactionsPageState();
}

class _GovernmentTransactionsPageState extends State<GovernmentTransactionsPage> {
  List<Transaction> transactions = [];
  List<Transaction> filteredTransactions = [];
  String searchText = '';

  @override
  void initState() {
    super.initState();
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    final data = await rootBundle.loadString('assets/transactions.json');
    final fullJson = json.decode(data);
    final lang = ConstantApp.language;
    final jsonList = fullJson[lang] as List<dynamic>;

    setState(() {
      transactions = jsonList.map((e) => Transaction.fromJson(e)).toList();
      filteredTransactions = transactions;
    });
  }

  void filterTransactions(String query) {
    final filtered = transactions.where((tx) =>
        tx.title.toLowerCase().contains(query.toLowerCase())
    ).toList();

    setState(() {
      searchText = query;
      filteredTransactions = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Government transactions'.tr)),
      body: transactions.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: filterTransactions,
              decoration: InputDecoration(
                hintText: 'Search...'.tr,
                prefixIcon: const Icon(Icons.search),
                contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredTransactions.length,
              itemBuilder: (context, index) {
                final tx = filteredTransactions[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: ListTile(
                    leading: const Icon(Icons.description, color: Colors.blue),
                    title: Text(
                      tx.title,
                      textDirection: ConstantApp.language == 'ar'
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                    ),
                    onTap: () {
                      Get.to(() => DetailPage(transaction: tx));
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

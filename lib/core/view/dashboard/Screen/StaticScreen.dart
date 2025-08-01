import 'package:bitfiat/core/model/crpto_model.dart';
import 'package:bitfiat/core/view/dashboard/Screen/CryptoDetailScreen.dart';
import 'package:bitfiat/service/api_service.dart';
import 'package:flutter/material.dart';

class StaticScreen extends StatefulWidget {
  const StaticScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _StaticScreenState createState() => _StaticScreenState();
}

class _StaticScreenState extends State<StaticScreen> {
  final CoinMarketCapService _apiService = CoinMarketCapService();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text("Statistics")),
        body: FutureBuilder<CryptoModel?>(
          future: _apiService.fetchCryptoData(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                  child:
                      CircularProgressIndicator()); // Show loader while fetching data
            }     
            if (snapshot.hasError ||
                snapshot.data == null ||
                snapshot.data!.data.isEmpty) {
              return const Center(child: Text("Failed to fetch data."));
            }
      
            List<Datum> cryptoList = snapshot.data!.data;
      
            return ListView.builder(
              itemCount: cryptoList.length,
              itemBuilder: (context, index) {
                var crypto = cryptoList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  elevation: 3,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Text(crypto.symbol
                          .substring(0, 1)), // First letter of symbol
                    ),
                    title: Text(crypto.name,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                        "Rank: ${crypto.cmcRank} | Price: \$${crypto.quote.usd.price.toStringAsFixed(2)}"),
                    trailing: const Icon(Icons.arrow_forward_ios,
                        size: 16, color: Colors.grey),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CryptoDetailScreen(crypto: crypto),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

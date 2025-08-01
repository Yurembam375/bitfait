import 'package:bitfiat/core/model/crpto_model.dart';
import 'package:flutter/material.dart';

class CryptoDetailScreen extends StatelessWidget {
  final Datum crypto;

  const CryptoDetailScreen({super.key, required this.crypto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(crypto.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                crypto.name,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                "Symbol: ${crypto.symbol}",
                style: const TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ),
            const Divider(thickness: 1, height: 20),
            _buildDetailRow("CMC Rank", "#${crypto.cmcRank}"),
            _buildDetailRow("Price (USD)",
                "\$${crypto.quote.usd.price.toStringAsFixed(2)}"),
            _buildDetailRow("Market Cap",
                "\$${crypto.quote.usd.marketCap.toStringAsFixed(2)}"),
            _buildDetailRow("24h Volume",
                "\$${crypto.quote.usd.volume24H.toStringAsFixed(2)}"),
            _buildDetailRow("Supply",
                "${crypto.circulatingSupply.toStringAsFixed(2)} ${crypto.symbol}"),
            _buildDetailRow(
                "Max Supply",
                crypto.maxSupply != null
                    ? crypto.maxSupply.toString()
                    : "Unlimited"),
            _buildDetailRow("24h % Change",
                "${crypto.quote.usd.percentChange24H.toStringAsFixed(2)}%"),
            _buildDetailRow(
                "Last Updated", crypto.lastUpdated.toLocal().toString()),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          Text(value,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w400)),
        ],
      ),
    );
  }
}

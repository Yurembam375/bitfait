  import 'dart:convert';
  import 'dart:developer';

  import 'package:bitfiat/core/model/crpto_model.dart';
  import 'package:http/http.dart' as http;

  class CoinMarketCapService {
    final String _apiKey = "0a11ecd9-e98d-4d5b-8122-ce651da2ddd2"; // Replace with your actual API Key
  //final String _apiKey = "aMFnhMIz4fUA9NEaO80U0njF8fo9aOAuIvHkWPwKZBnrNLd9Fe6AwJWxcsNZKVUx";
    Future<CryptoModel?> fetchCryptoData() async {
      try {
        final Uri uri = Uri.parse(
            "https://pro-api.coinmarketcap.com/v1/cryptocurrency/listings/latest?start=1&limit=50&convert=USD");

        final response = await http.get(
          uri,
          headers: {
            "Accept": "application/json",
            "X-CMC_PRO_API_KEY": _apiKey,
          },
        );
        log("Response Status Code: ${response.statusCode}");
        log("Raw Response Body: ${response.body}"); // Debug API Response

        if (response.statusCode == 200) {
          final Map<String, dynamic>? jsonData = json.decode(response.body);

          if (jsonData == null || !jsonData.containsKey("data")) {
            log("Error: API response does not contain expected data");
            return null;
          }

          return CryptoModel.fromJson(jsonData);
        } else {
          log("API Error: ${response.statusCode} - ${response.body}");
          return null;
        }
      } catch (e) {
        log("Error fetching data: $e");
        return null;
      }
    }
  } 
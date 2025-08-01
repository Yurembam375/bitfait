// ignore: file_names
class CryptoModel {
  final List<Datum> data;

  CryptoModel({
    required this.data,
  });

  // ✅ Ensure this method is correctly defined
  factory CryptoModel.fromJson(Map<String, dynamic> json) {
    return CryptoModel(
      data: json["data"] != null
          ? List<Datum>.from(json["data"].map((x) => Datum.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  final int id;
  final String name;
  final String symbol;
  final String slug;
  final double numMarketPairs;
  final DateTime dateAdded;
  final List<String> tags;
  final double? maxSupply;
  final double circulatingSupply;
  final double totalSupply;
  final bool infiniteSupply;
  final Platform? platform;
  final double cmcRank;
  final dynamic selfReportedCirculatingSupply;
  final dynamic selfReportedMarketCap;
  final dynamic tvlRatio;
  final DateTime lastUpdated;
  final Quote quote;

  Datum({
    required this.id,
    required this.name,
    required this.symbol,
    required this.slug,
    required this.numMarketPairs,
    required this.dateAdded,
    required this.tags,
    required this.maxSupply,
    required this.circulatingSupply,
    required this.totalSupply,
    required this.infiniteSupply,
    required this.platform,
    required this.cmcRank,
    required this.selfReportedCirculatingSupply,
    required this.selfReportedMarketCap,
    required this.tvlRatio,
    required this.lastUpdated,
    required this.quote,
  });

  factory Datum.fromJson(Map<String, dynamic> json) {
    return Datum(
      id: json["id"] ?? 0,
      name: json["name"] ?? "Unknown",
      symbol: json["symbol"] ?? "N/A",
      slug: json["slug"] ?? "unknown",
      numMarketPairs: (json["num_market_pairs"] ?? 0).toDouble(),
      dateAdded: json["date_added"] != null ? DateTime.parse(json["date_added"]) : DateTime.now(),
      tags: json["tags"] != null ? List<String>.from(json["tags"]) : [],
      maxSupply: json["max_supply"] != null ? (json["max_supply"] as num).toDouble() : null,
      circulatingSupply: (json["circulating_supply"] ?? 0.0).toDouble(),
      totalSupply: (json["total_supply"] ?? 0.0).toDouble(),
      infiniteSupply: json["infinite_supply"] ?? false,
      platform: json["platform"] != null ? Platform.fromJson(json["platform"]) : null,
      cmcRank: (json["cmc_rank"] ?? 0).toDouble(),
      selfReportedCirculatingSupply: json["self_reported_circulating_supply"],
      selfReportedMarketCap: json["self_reported_market_cap"],
      tvlRatio: json["tvl_ratio"],
      lastUpdated: json["last_updated"] != null ? DateTime.parse(json["last_updated"]) : DateTime.now(),
      quote: Quote.fromJson(json["quote"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "symbol": symbol,
        "slug": slug,
        "num_market_pairs": numMarketPairs,
        "date_added": dateAdded.toIso8601String(),
        "tags": List<dynamic>.from(tags.map((x) => x)),
        "max_supply": maxSupply,
        "circulating_supply": circulatingSupply,
        "total_supply": totalSupply,
        "infinite_supply": infiniteSupply,
        "platform": platform?.toJson(),
        "cmc_rank": cmcRank,
        "self_reported_circulating_supply": selfReportedCirculatingSupply,
        "self_reported_market_cap": selfReportedMarketCap,
        "tvl_ratio": tvlRatio,
        "last_updated": lastUpdated.toIso8601String(),
        "quote": quote.toJson(),
      };
}

class Platform {
  final int id;
  final String name;
  final String symbol;
  final String slug;
  final String tokenAddress;

  Platform({
    required this.id,
    required this.name,
    required this.symbol,
    required this.slug,
    required this.tokenAddress,
  });

  factory Platform.fromJson(Map<String, dynamic> json) => Platform(
        id: json["id"] ?? 0,
        name: json["name"] ?? "Unknown",
        symbol: json["symbol"] ?? "N/A",
        slug: json["slug"] ?? "unknown",
        tokenAddress: json["token_address"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "symbol": symbol,
        "slug": slug,
        "token_address": tokenAddress,
      };
}

class Quote {
  final Usd usd;

  Quote({
    required this.usd,
  });

  factory Quote.fromJson(Map<String, dynamic> json) => Quote(
        usd: Usd.fromJson(json["USD"] ?? {}),
      );

  Map<String, dynamic> toJson() => {
        "USD": usd.toJson(),
      };
}

class Usd {
  final double price;
  final double volume24H;
  final double volumeChange24H;
  final double percentChange1H;
  final double percentChange24H;
  final double percentChange7D;
  final double percentChange30D;
  final double percentChange60D;
  final double percentChange90D;
  final double marketCap;
  final double marketCapDominance;
  final double fullyDilutedMarketCap;
  final dynamic tvl;
  final DateTime lastUpdated;

  Usd({
    required this.price,
    required this.volume24H,
    required this.volumeChange24H,
    required this.percentChange1H,
    required this.percentChange24H,
    required this.percentChange7D,
    required this.percentChange30D,
    required this.percentChange60D,
    required this.percentChange90D,
    required this.marketCap,
    required this.marketCapDominance,
    required this.fullyDilutedMarketCap,
    required this.tvl,
    required this.lastUpdated,
  });

  factory Usd.fromJson(Map<String, dynamic> json) => Usd(
        price: json["price"]?.toDouble() ?? 0.0,
        volume24H: json["volume_24h"]?.toDouble() ?? 0.0,
        volumeChange24H: json["volume_change_24h"]?.toDouble() ?? 0.0,
        percentChange1H: json["percent_change_1h"]?.toDouble() ?? 0.0,
        percentChange24H: json["percent_change_24h"]?.toDouble() ?? 0.0,
        percentChange7D: json["percent_change_7d"]?.toDouble() ?? 0.0,
        percentChange30D: json["percent_change_30d"]?.toDouble() ?? 0.0,
        percentChange60D: json["percent_change_60d"]?.toDouble() ?? 0.0,
        percentChange90D: json["percent_change_90d"]?.toDouble() ?? 0.0,
        marketCap: json["market_cap"]?.toDouble() ?? 0.0,
        marketCapDominance: json["market_cap_dominance"]?.toDouble() ?? 0.0,
        fullyDilutedMarketCap: json["fully_diluted_market_cap"]?.toDouble() ?? 0.0,
        tvl: json["tvl"],
        lastUpdated: json["last_updated"] != null ? DateTime.parse(json["last_updated"]) : DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        "price": price,
        "volume_24h": volume24H,
        "volume_change_24h": volumeChange24H,
        "percent_change_1h": percentChange1H,
        "percent_change_24h": percentChange24H,
        "percent_change_7d": percentChange7D,
        "percent_change_30d": percentChange30D,
        "percent_change_60d": percentChange60D,
        "percent_change_90d": percentChange90D,
        "market_cap": marketCap,
        "market_cap_dominance": marketCapDominance,
        "fully_diluted_market_cap": fullyDilutedMarketCap,
        "tvl": tvl,
        "last_updated": lastUpdated.toIso8601String(),
      };
}
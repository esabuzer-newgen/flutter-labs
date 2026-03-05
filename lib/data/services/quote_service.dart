import 'dart:convert';
import 'package:http/http.dart' as http;

class QuoteService {
  final http.Client _client;
  QuoteService({http.Client? client}) : _client = client ?? http.Client();

  Future<String> fetchRandomQuote() async {
    final uri = Uri.parse(
      'https://api.forismatic.com/api/1.0/?method=getQuote&format=json&lang=ru',
    );

    final res = await _client.get(uri);

    if (res.statusCode != 200) {
      throw Exception('Quote API error: ${res.statusCode}');
    }

    final data = jsonDecode(res.body);
    final quote = data['quoteText'] ?? '';
    final author = data['quoteAuthor'] ?? '';

    if (author.isEmpty) {
      return quote;
    }

    return '$quote — $author';
  }
}
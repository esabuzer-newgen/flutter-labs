import 'dart:convert';
import 'package:http/http.dart' as http;

class QuoteService {
  final http.Client _client;
  QuoteService({http.Client? client}) : _client = client ?? http.Client();

  Future<String> fetchRandomQuote() async {
    final uri = Uri.parse('https://api.quotable.io/random');
    final res = await _client.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Quote API error: ${res.statusCode}');
    }
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    final content = (data['content'] as String?) ?? '';
    final author = (data['author'] as String?) ?? '';
    if (content.isEmpty) return '...';
    return author.isEmpty ? content : '$content — $author';
  }
}
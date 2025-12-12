import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/apod_model.dart';
import '../core/constants.dart';

class NasaApiService {
  /// Fetches one random APOD
  Future<Apod> fetchRandomApod() async {
    final url = Uri.parse("$apodUrl?api_key=$nasaApiKey&count=1"); // count=1 gives a random image
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List jsonList = jsonDecode(response.body);
      return Apod.fromJson(jsonList[0]);
    } else {
      throw Exception("Failed to fetch NASA APOD");
    }
  }
}

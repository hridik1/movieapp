import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:movie_app/app_module/components/app_urls.dart';
import 'package:movie_app/app_module/home_Screen/model/movielist_model.dart';

Future<MovieListModel> viewProductnew({required String orderId}) async {
  try {
    // final Map<String, dynamic> data = {'orderId': orderId};

    final url = Uri.parse(Urls.movielistapi);

    final resp = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      // body: jsonEncode(data),
    );

    if (resp.statusCode == 200) {
      print('Response data: ${resp.body}');
      return MovieListModel.fromJson(jsonDecode(resp.body));
    } else {
      throw Exception('Failed to load response: ${resp.statusCode}');
    }
  } on SocketException {
    throw Exception('No internet connection');
  } on HttpException {
    throw Exception('HTTP error occurred');
  } on FormatException {
    throw Exception('Invalid response format');
  } catch (e) {
    throw Exception('Unexpected error: $e');
  }
}

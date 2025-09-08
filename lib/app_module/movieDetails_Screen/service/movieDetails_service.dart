// import 'dart:convert';
// import 'dart:io';
// import 'package:delisha/app_constants/app_urls.dart';
// import 'package:delisha/app_modules/schedule_module/model/viewproduct_model.dart';
// import 'package:http/http.dart' as http;

// Future<ViewProductModel> viewProductnew({
//   required String orderId,
// }) async {
//   try {
//     final Map<String, dynamic> data = {
//       'orderId': orderId,
//     }; 

//     final url = Uri.parse(Urls.viewProduct);

//     final resp = await http.post(
//       url,
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode(data),
//     );

//     if (resp.statusCode == 200) {
//       return ViewProductModel.fromJson(jsonDecode(resp.body));
//     } else {
//       throw Exception('Failed to load response: ${resp.statusCode}');
//     }
//   } on SocketException {
//     throw Exception('No internet connection');
//   } on HttpException {
//     throw Exception('HTTP error occurred');
//   } on FormatException {
//     throw Exception('Invalid response format');
//   } catch (e) {
//     throw Exception('Unexpected error: $e');
//   }
// }






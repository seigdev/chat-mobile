import 'dart:io';

import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:http/http.dart' as http;

class MultipartFormDataUploader {
  final Uri url;
  final Map<String, dynamic> textFields;
  final List<File> imageFiles;
  final String authToken;

  MultipartFormDataUploader({
    required this.url,
    required this.textFields,
    required this.imageFiles,
    required this.authToken,
  });

  static Future<http.Response> uploadProperty({
    required String apartmentType,
    required String caption,
    double? budget,
    required String location,
    required int bedroom,
    required int bathroom,
    required String floor,
    required bool parking,
    required bool pop,
    required bool scheduleProperty,
    double? rentPrice,
    double? shortletPrice,
    required DateTime purchasedAt,
    double? purchasePrice,
    List<File>? pictures,
  }) async {
    final String baseUrl = EnvironmentPath.baseUrl;

    Uri url = Uri.parse('$baseUrl/properties');

    var request = http.MultipartRequest('POST', url);

    final authToken = CacheStorage.fetchString("accessToken");

    // Add authorization header if needed
    request.headers['Authorization'] = 'Bearer $authToken';

    // Add each file to the request
    for (var file in pictures ?? []) {
      var fileToUpload = await http.MultipartFile.fromPath('file', file.path);
      request.files.add(fileToUpload);
    }

    // Add form fields (text data)
    request.fields['ApartmentType'] = apartmentType;
    request.fields['Caption'] = caption;
    request.fields['Budget'] = budget?.toString() ?? '';
    request.fields['Location'] = location;
    request.fields['Bedroom'] = bedroom.toString();
    request.fields['Bathroom'] = bathroom.toString();
    request.fields['Floor'] = floor;
    request.fields['Parking'] = parking.toString();
    request.fields['POP'] = pop.toString();
    request.fields['ScheduleProperty'] = scheduleProperty.toString();
    request.fields['RentPrice'] = rentPrice?.toString() ?? '';
    request.fields['ShortletPrice'] = shortletPrice?.toString() ?? '';
    request.fields['PurhcasedAt'] = purchasedAt.toIso8601String();
    request.fields['PurchasePrice'] = purchasePrice?.toString() ?? '';

    // Send the request
    var response = await request.send();

    return http.Response.fromStream(response);
  }
}

// ignore_for_file: avoid_print

import 'dart:async';
import 'dart:convert';
import 'package:admin_e_commerce_app/core/class/statusrequest.dart';
import 'package:admin_e_commerce_app/core/function/checkinternet.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

class Crud {
  Future<Either<StatusRequest, Map>> postData(String urlLink, Map data) async {
    try {
      if (!await checkInternet()) {
        return Left(StatusRequest.offlineFailure);
      }

      // ✅ تأكد أن البيانات Strings (مهم لـ PHP)
      final Map<String, String> body = data.map(
        (key, value) => MapEntry(key.toString(), value.toString()),
      );

      final response = await http
          .post(
            Uri.parse(urlLink),
            body: body,
            headers: const {
              'Accept': 'application/json',
              'Content-Type': 'application/x-www-form-urlencoded',
            },
          )
          .timeout(const Duration(seconds: 30));

      print('StatusCode: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final trimmed = response.body.trim();

        final cleanBody = trimmed.split('<br').first.trim();

        if (cleanBody.startsWith('{') || cleanBody.startsWith('[')) {
          try {
            final responseBody = jsonDecode(cleanBody);
            return Right(responseBody);
          } catch (e) {
            print('JSON Decoding Error: $e');
            return Left(StatusRequest.serverException);
          }
        } else {
          print('Server returned non-JSON response');
          return Left(StatusRequest.serverFailure);
        }
      } else {
        print('Server responded with status: ${response.statusCode}');
        return Left(StatusRequest.serverFailure);
      }
    } on http.ClientException catch (e) {
      print('Network Error: $e');
      return Left(StatusRequest.serverFailure);
    } on TimeoutException catch (e) {
      print('Timeout Error: $e');
      return Left(StatusRequest.serverException);
    } catch (e) {
      print('Unexpected Error: $e');
      return Left(StatusRequest.serverException);
    }
  }
}

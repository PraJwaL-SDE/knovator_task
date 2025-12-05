import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:knovator_task/app/service/api_url.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:knovator_task/app/utils/widgets/pretty_dialog.dart';


class ApiService {
  static String _completeUrl(String endpoint) {
    if (endpoint.startsWith('http://') || endpoint.startsWith('https://')) {
      return endpoint;
    }
    return ApiUrl.baseUrl + endpoint;
  }

  static Future<dynamic> get(BuildContext context, String url) async {
    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity == ConnectivityResult.none) {
      await showPrettyDialog(
        context,
        title: "No Internet",
        message: "Please check your connection.",
        icon: Icons.wifi_off_rounded,
        iconColor: Colors.redAccent,
      );
      return null;
    }

    try {
      final res = await http.get(Uri.parse(_completeUrl(url)));
      if (res.statusCode >= 200 && res.statusCode < 300) {
        return jsonDecode(res.body);
      } else {
        await showPrettyDialog(
          context,
          title: "Error",
          message: "Error ${res.statusCode}: ${res.reasonPhrase}",
          icon: Icons.error_outline_rounded,
          iconColor: Colors.orange,
        );
        return null;
      }
    } catch (e) {
      await showPrettyDialog(
        context,
        title: "Network Error",
        message: "Something went wrong. Please try again.",
        icon: Icons.cloud_off_rounded,
        iconColor: Colors.redAccent,
      );
      return null;
    }
  }
}

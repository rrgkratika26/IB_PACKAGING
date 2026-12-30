import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';

class UpdateService {
  static const String apiUrl =
      'https://api.jsonbin.io/v3/b/6b34a0bb27a63f3294e25700/latest';


  static Future<Map<String, dynamic>> checkUpdate() async {
    final package = await PackageInfo.fromPlatform();

    final response = await http.get(Uri.parse(apiUrl));

    print('API STATUS: ${response.statusCode}');
    print('API BODY: ${response.body}');

    if (response.statusCode != 200) {
      throw Exception('API failed: ${response.statusCode}');
    }

    final result = jsonDecode(response.body);
    final data = result['record'];

    final currentBuild = int.tryParse(package.buildNumber) ?? 0;
    final latestBuild = int.tryParse(
      data['buildNumber'].toString(),
    ) ?? 0;

    return {
      'updateAvailable': latestBuild > currentBuild,
      'version': data['version'],
      'apkUrl': data['apkUrl'],
      'forceUpdate': data['forceUpdate'] ?? false,
      'releaseNotes': data['releaseNotes'] ?? '',
    };
  }

}
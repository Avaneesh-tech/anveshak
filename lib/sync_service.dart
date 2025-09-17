import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/database_helper.dart';
import 'package:myapp/farm_data.dart';

class SyncService {
  static const String _uploadUrl = 'https://example.com/upload'; // Replace with your actual upload URL

  static Future<void> init() async {
    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> result) {
      if (result.contains(ConnectivityResult.mobile) || result.contains(ConnectivityResult.wifi)) {
        _syncData();
      }
    });
  }

  static Future<void> _syncData() async {
    final unsyncedData = await DatabaseHelper.instance.getUnsyncedFarmData();
    for (var farmData in unsyncedData) {
      try {
        final imageFile = File(farmData.imagePath);
        final request = http.MultipartRequest('POST', Uri.parse(_uploadUrl));
        request.files.add(await http.MultipartFile.fromPath('image', imageFile.path));
        request.fields['farmerId'] = farmData.farmerId;
        request.fields['batchId'] = farmData.batchId;
        request.fields['latitude'] = farmData.latitude.toString();
        request.fields['longitude'] = farmData.longitude.toString();
        request.fields['timestamp'] = farmData.timestamp.toIso8601String();

        final response = await request.send();

        if (response.statusCode == 200) {
          final updatedFarmData = FarmData(
            id: farmData.id,
            imagePath: farmData.imagePath,
            farmerId: farmData.farmerId,
            batchId: farmData.batchId,
            latitude: farmData.latitude,
            longitude: farmData.longitude,
            timestamp: farmData.timestamp,
            isSynced: true,
          );
          await DatabaseHelper.instance.updateFarmData(updatedFarmData);
        }
      } catch (e) {
        print(e);
      }
    }
  }
}

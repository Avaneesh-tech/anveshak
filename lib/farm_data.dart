class FarmData {
  final int? id;
  final String imagePath;
  final String farmerId;
  final String batchId;
  final double latitude;
  final double longitude;
  final DateTime timestamp;
  final bool isSynced;

  FarmData({
    this.id,
    required this.imagePath,
    required this.farmerId,
    required this.batchId,
    required this.latitude,
    required this.longitude,
    required this.timestamp,
    this.isSynced = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'imagePath': imagePath,
      'farmerId': farmerId,
      'batchId': batchId,
      'latitude': latitude,
      'longitude': longitude,
      'timestamp': timestamp.toIso8601String(),
      'isSynced': isSynced ? 1 : 0,
    };
  }
}

/// Model for attendance record with before and after class reflection data
class AttendanceRecord {
  final String id;
  final String previousTopic;
  final String expectedTopic;
  final int mood;
  final String learnedToday;
  final String feedback;
  final double latitude;
  final double longitude;
  final String qrCode;
  final DateTime checkInTime;
  final DateTime finishTime;

  AttendanceRecord({
    required this.id,
    required this.previousTopic,
    required this.expectedTopic,
    required this.mood,
    required this.learnedToday,
    required this.feedback,
    required this.latitude,
    required this.longitude,
    required this.qrCode,
    required this.checkInTime,
    required this.finishTime,
  });

  /// Convert to JSON for storage/transmission
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'previousTopic': previousTopic,
      'expectedTopic': expectedTopic,
      'mood': mood,
      'learnedToday': learnedToday,
      'feedback': feedback,
      'latitude': latitude,
      'longitude': longitude,
      'qrCode': qrCode,
      'checkInTime': checkInTime.toIso8601String(),
      'finishTime': finishTime.toIso8601String(),
    };
  }

  /// Create from JSON
  factory AttendanceRecord.fromJson(Map<String, dynamic> json) {
    return AttendanceRecord(
      id: json['id'] as String,
      previousTopic: json['previousTopic'] as String,
      expectedTopic: json['expectedTopic'] as String,
      mood: json['mood'] as int,
      learnedToday: json['learnedToday'] as String,
      feedback: json['feedback'] as String,
      latitude: json['latitude'] as double,
      longitude: json['longitude'] as double,
      qrCode: json['qrCode'] as String,
      checkInTime: DateTime.parse(json['checkInTime'] as String),
      finishTime: DateTime.parse(json['finishTime'] as String),
    );
  }

  /// Get mood emoji representation
  String getMoodEmoji() {
    switch (mood) {
      case 1:
        return '😡 Very negative';
      case 2:
        return '🙁 Negative';
      case 3:
        return '😐 Neutral';
      case 4:
        return '🙂 Positive';
      case 5:
        return '😄 Very positive';
      default:
        return '😐 Unknown';
    }
  }

  /// Get session duration in minutes
  int getSessionDuration() {
    return finishTime.difference(checkInTime).inMinutes;
  }

  /// Get GPS location as string
  String getLocationString() {
    return 'Lat: ${latitude.toStringAsFixed(6)}, Lng: ${longitude.toStringAsFixed(6)}';
  }

  /// Create a copy with modifications
  AttendanceRecord copyWith({
    String? id,
    String? previousTopic,
    String? expectedTopic,
    int? mood,
    String? learnedToday,
    String? feedback,
    double? latitude,
    double? longitude,
    String? qrCode,
    DateTime? checkInTime,
    DateTime? finishTime,
  }) {
    return AttendanceRecord(
      id: id ?? this.id,
      previousTopic: previousTopic ?? this.previousTopic,
      expectedTopic: expectedTopic ?? this.expectedTopic,
      mood: mood ?? this.mood,
      learnedToday: learnedToday ?? this.learnedToday,
      feedback: feedback ?? this.feedback,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      qrCode: qrCode ?? this.qrCode,
      checkInTime: checkInTime ?? this.checkInTime,
      finishTime: finishTime ?? this.finishTime,
    );
  }

  @override
  String toString() {
    return 'AttendanceRecord(id: $id, previousTopic: $previousTopic, expectedTopic: $expectedTopic, mood: $mood, learnedToday: $learnedToday, feedback: $feedback, latitude: $latitude, longitude: $longitude, qrCode: $qrCode, checkInTime: $checkInTime, finishTime: $finishTime)';
  }
}

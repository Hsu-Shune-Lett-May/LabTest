import 'dart:developer' as developer;

/// Service for managing attendance operations (deprecated - use DatabaseService instead)
class AttendanceService {
  static final AttendanceService _instance = AttendanceService._internal();

  factory AttendanceService() {
    return _instance;
  }

  AttendanceService._internal();

  /// This service is maintained for backward compatibility
  /// For new implementations, use DatabaseService for persistent storage
  
  @deprecated
  void startClass(String classId, String className) {
    developer.log('AttendanceService is deprecated. Use DatabaseService instead.');
  }

  @deprecated
  bool checkInStudent(String studentId, String studentName, {String? location}) {
    developer.log('AttendanceService is deprecated. Use DatabaseService instead.');
    return false;
  }

  @deprecated
  dynamic getCurrentSession() {
    developer.log('AttendanceService is deprecated. Use DatabaseService instead.');
    return null;
  }

  @deprecated
  dynamic finishClass() {
    developer.log('AttendanceService is deprecated. Use DatabaseService instead.');
    return null;
  }

  @deprecated
  List<dynamic> getAttendanceRecords() {
    developer.log('AttendanceService is deprecated. Use DatabaseService instead.');
    return [];
  }

  @deprecated
  int getSessionDuration() {
    developer.log('AttendanceService is deprecated. Use DatabaseService instead.');
    return 0;
  }
}

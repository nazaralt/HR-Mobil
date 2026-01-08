class AppSession {
  static int? userId;
  static String? role; // 'HR' | 'EMP'
  static int? calisanId;

  static bool get isHr => (role ?? '').toUpperCase() == 'HR';
  static bool get isEmp => (role ?? '').toUpperCase() == 'EMP';

  static void clear() {
    userId = null;
    role = null;
    calisanId = null;
  }
}

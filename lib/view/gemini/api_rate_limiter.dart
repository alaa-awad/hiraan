import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class ApiRateLimiter {
  static const String _kDailyRequestCountKey = 'dailyRequestCount';
  static const String _kLastUsageDateKey = 'lastUsageDate';

  // الحد الأقصى للطلبات اليومية لكل مستخدم
  // المستخدم بيبدأ بـ 10 طلبات
  static const int _maxDailyRequests = 20;

  SharedPreferences? _prefs;
  int _currentDailyRequests = 0;
  DateTime? _lastUsageDate;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _loadUsage();
  }

  void _loadUsage() {
    _currentDailyRequests = _prefs?.getInt(_kDailyRequestCountKey) ?? 0;
    final String? lastDateString = _prefs?.getString(_kLastUsageDateKey);
    if (lastDateString != null) {
      _lastUsageDate = DateTime.tryParse(lastDateString);
    }

    // إذا كان التاريخ مختلف عن اليوم، نصفر العداد ونرجعه للحد الأقصى (10)
    if (_lastUsageDate == null || !isSameDay(_lastUsageDate!, DateTime.now())) {
      _currentDailyRequests = 0; // يتم تصفيره لكي يعود المستخدم لحصته الأساسية
      _lastUsageDate = DateTime.now();
      _saveUsage();
    }
  }

  Future<void> _saveUsage() async {
    await _prefs?.setInt(_kDailyRequestCountKey, _currentDailyRequests);
    await _prefs?.setString(
        _kLastUsageDateKey, DateFormat('yyyy-MM-dd').format(DateTime.now()));
  }

  bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  // هذه الدالة ستتحقق إذا كان المستخدم ما زال لديه طلبات متبقية
  bool canMakeRequest() {
    _loadUsage(); // تحديث لضمان أن العداد صحيح ومصفر إذا كان اليوم جديد

    // المستخدم يمكنه عمل طلب إذا كان عدد الطلبات التي استخدمها أقل من الحد الأقصى
    return _currentDailyRequests < _maxDailyRequests;
  }

  // تزيد عداد الطلبات التي تم استخدامها
  Future<void> incrementRequestCount() async {
    _currentDailyRequests++;
    await _saveUsage();
  }

  // تضيف طلبات إضافية (تطرح من العداد، مما يزيد الطلبات المتبقية)
  Future<void> addBonusRequests(int count) async {
    _currentDailyRequests -= count;
    if (_currentDailyRequests < 0) {
      _currentDailyRequests = 0; // لنتأكد أنه لا يصبح سالبًا
    }
    await _saveUsage();
  }

  // ترجع عدد الطلبات المتبقية للمستخدم
  int getRemainingRequests() {
    _loadUsage(); // تحديث لضمان الرقم الصحيح
    return _maxDailyRequests - _currentDailyRequests;
  }
}

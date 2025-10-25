import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:hiraan/utils/constant_app.dart';
import '../admob/reward_ad_screen.dart';
import 'api_rate_limiter.dart';

class GeminiScreen extends StatefulWidget {
  const GeminiScreen({super.key});

  @override
  State<GeminiScreen> createState() => _GeminiScreenState();
}

class _GeminiScreenState extends State<GeminiScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];
  late final GenerativeModel _model;
  final ApiRateLimiter _rateLimiter = ApiRateLimiter();
  late InputBorder inputBorder;

  int _remainingRequests = 0;
  bool _welcomeMessageShown = false;

  @override
  void initState() {
    super.initState();
    _model = GenerativeModel(
        model: 'gemini-1.5-flash', apiKey: ConstantApp.your_api_key);

    _rateLimiter.init().then((_) {
      _updateRemainingRequests(); // تحديث العداد عند التهيئة

      // عرض رسالة ترحيبية أو تنبيه عند بدء التطبيق
      if (!_welcomeMessageShown) {
        _messages.add({
          'role': 'model',
          'text': 'Hello! How can I help you today?'.tr // رسالة ترحيبية
        });
        setState(() {
          _welcomeMessageShown = true;
        });
      }

      if (_rateLimiter.getRemainingRequests() <= 0) {
        _showLimitReachedMessage(); // عرض رسالة تجاوز الحد مع خيار الإعلان
      }
    });

    inputBorder = OutlineInputBorder(
        borderRadius: BorderRadius.circular(7),
        borderSide: const BorderSide(color: Colors.white));
  }

  // دالة لتحديث عدد الطلبات المتبقية في الواجهة
  void _updateRemainingRequests() {
    setState(() {
      _remainingRequests = _rateLimiter.getRemainingRequests();
    });
  }

  // دالة موحدة لعرض رسالة تجاوز الحد مع خيار الإعلان
  void _showLimitReachedMessage() {
    const String limitExceededMessage =
        'You have reached your daily limit. Watch an ad to continue.';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(limitExceededMessage.tr),
        duration: const Duration(seconds: 8),
        action: SnackBarAction(
          label: 'Watch Ad'.tr,
          onPressed: () async {
            final bool? rewarded = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RewardAdScreen(rateLimiter: _rateLimiter),
              ),
            );
            if (rewarded == true) {
              _showLimitWarning('Requests added successfully!'.tr);
              _updateRemainingRequests(); // تحديث العداد بعد المكافأة
            }
          },
        ),
      ),
    );
  }

  void _showLimitWarning(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 5),
      ),
    );
  }

  Future<void> _sendMessage() async {
    final String text = _controller.text;
    _controller.clear();

    if (text.isEmpty) return;
    if (!_rateLimiter.canMakeRequest()) {
      setState(() {
        _messages.add({
          'role': 'model',
          'text':
              'You have reached your daily limit. Watch an ad to continue.'.tr
        });
      });
      _showLimitReachedMessage();
      return;
    }

    setState(() {
      _messages.add({'role': 'user', 'text': text});
      _messages.add({'role': 'model', 'text': 'Replying...'.tr});
      _updateRemainingRequests();
    });

    try {
      final chat = _model.startChat(
          history:
              _messages.map((msg) => Content.text(msg['text'] ?? '')).toList());

      final response = await chat.sendMessage(Content.text(text));
      await _rateLimiter.incrementRequestCount();

      setState(() {
        _messages.last = {
          'role': 'model',
          'text': response.text ?? 'No response'.tr
        };
        _updateRemainingRequests(); // تحديث العداد بعد الرد الناجح
      });

      if (_rateLimiter.getRemainingRequests() <= 0) {
        _showLimitReachedMessage(); // إذا نفدت الطلبات بعد الرد
      }
    } catch (e) {
      setState(() {
        _messages.last = {
          'role': 'model',
          'text': "There is an error in the server, try again later.".tr
        };
        _updateRemainingRequests(); // تحديث العداد حتى لو فيه خطأ
      });
      print('${"Error sending message:".tr} $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    // تحديد ما إذا كان حقل النص يجب أن يكون فعالاً أم لا
    final bool canType = _rateLimiter.getRemainingRequests() > 0;

    return Scaffold(
      appBar: AppBar(
        title: Text('Ask AI'.tr),
        actions: [
          // عداد الطلبات المتبقية في الـ AppBar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(width: 0.2, color: Colors.white),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        //'${"Requests:".tr} $_remainingRequests',
                        '$_remainingRequests',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2.0),
                        child: Icon(
                          Icons.star,
                          color: Colors.amberAccent.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // زر مشاهدة الإعلان
          IconButton(
            icon: const Icon(Icons.ondemand_video_sharp),
            tooltip: 'Get more requests'.tr,
            onPressed: () async {
              final bool? rewarded = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      RewardAdScreen(rateLimiter: _rateLimiter),
                ),
              );
              if (rewarded == true) {
                _showLimitWarning('Requests added successfully!'.tr);
                _updateRemainingRequests(); // تحديث العداد بعد المكافأة
              }
            },
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              reverse: true, // عشان الرسائل الجديدة تظهر تحت
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[
                    _messages.length - 1 - index]; // عرض الرسائل بترتيب عكسي
                final bool isUser = message['role'] == 'user';

                // تصميم الرسائل
                return Align(
                  alignment:
                      isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                        vertical: 4.0, horizontal: 8.0),
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.blue[100] : Colors.green[100],
                      borderRadius: BorderRadius.circular(15.0), // بوردر 15
                    ),
                    child: GestureDetector(
                        onLongPress: () {
                          Clipboard.setData(
                              ClipboardData(text: message['text'] ?? ""));
                          ConstantApp.showSnakeBarSuccess(
                              context, "Text copied to clipboard!".tr);
                          print("long press");
                        },
                        child: Text(message['text']!)),
                  ),
                );
              },
            ),
          ),
          // --- حقل النص وزر الإرسال ---
          Container(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      enabled: canType,
                      decoration: InputDecoration(
                        enabledBorder: inputBorder,
                        filled: true,
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7),
                            borderSide:
                                BorderSide(color: Colors.white.withOpacity(1))),
                        disabledBorder: inputBorder,
                        fillColor: Colors.white,
                        border: inputBorder,
                        labelText: canType
                            ? 'Write your message...'.tr
                            : 'Watch an ad to continue...'.tr,
                      ),
                      onSubmitted: canType ? (_) => _sendMessage() : null,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: canType
                        ? _sendMessage
                        : null, // زر الإرسال غير فعال أيضاً
                  ),
                ],
              ),
            ),
          ),
          // --- زر "Watch Ad" الخاص إذا نفد الرصيد (أسفل حقل النص) ---
          if (!canType) // يظهر فقط إذا كان المستخدم قد وصل للحد الأقصى
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton.icon(
                onPressed: () async {
                  final bool? rewarded = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          RewardAdScreen(rateLimiter: _rateLimiter),
                    ),
                  );
                  if (rewarded == true) {
                    _showLimitWarning('Requests added successfully!'.tr);
                    _updateRemainingRequests(); // تحديث العداد
                  }
                },
                icon: const Icon(Icons.videocam),
                label: Text('Watch Ad to get more requests'.tr),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50), // زر بعرض كامل
                  backgroundColor: Colors.amber, // لون مميز
                  foregroundColor: Colors.white,
                  textStyle: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fibrelink/models/user_model.dart';
import 'package:fibrelink/models/subscription_model.dart';
import 'package:fibrelink/models/usage_model.dart';

class DataService {
  static const String _userKey = 'user_data';
  static const String _subscriptionsKey = 'subscriptions_data';
  static const String _usageKey = 'usage_data';
  static const String _billsKey = 'bills_data';

  // Sample data for demonstration
  static List<Subscription> getSampleSubscriptions() => [
    const Subscription(
      id: '1',
      name: 'Basic',
      nameArabic: 'الأساسي',
      speed: 50,
      price: 150,
      description: 'Perfect for basic internet needs',
      descriptionArabic: 'مثالي لاحتياجات الإنترنت الأساسية',
      features: ['50 Mbps Speed', 'Unlimited Data', '24/7 Support', 'Free Installation'],
      featuresArabic: ['سرعة 50 ميجابت', 'بيانات غير محدودة', 'دعم 24/7', 'تركيب مجاني'],
    ),
    const Subscription(
      id: '2',
      name: 'Premium',
      nameArabic: 'المميز',
      speed: 100,
      price: 250,
      description: 'Great for families and streaming',
      descriptionArabic: 'رائع للعائلات والبث المباشر',
      features: ['100 Mbps Speed', 'Unlimited Data', 'Priority Support', 'Free Router'],
      featuresArabic: ['سرعة 100 ميجابت', 'بيانات غير محدودة', 'دعم أولوية', 'راوتر مجاني'],
      isPopular: true,
    ),
    const Subscription(
      id: '3',
      name: 'Ultra',
      nameArabic: 'فائق السرعة',
      speed: 200,
      price: 400,
      description: 'Maximum speed for heavy users',
      descriptionArabic: 'أقصى سرعة للمستخدمين الكثيفين',
      features: ['200 Mbps Speed', 'Unlimited Data', 'VIP Support', 'Advanced Router'],
      featuresArabic: ['سرعة 200 ميجابت', 'بيانات غير محدودة', 'دعم VIP', 'راوتر متقدم'],
    ),
  ];

  static User getSampleUser() => User(
    id: 'user_001',
    name: 'أحمد محمد علي',
    email: 'ahmed.m@email.com',
    phoneNumber: '+966501234567',
    address: 'الرياض، حي النخيل، شارع الملك فهد',
    createdAt: DateTime(2023, 6, 15),
    subscriptionType: 'Premium',
  );

  static List<UsageData> getSampleUsageData() {
    final now = DateTime.now();
    return List.generate(30, (index) {
      final date = now.subtract(Duration(days: 29 - index));
      final baseUsage = 50 + (index * 2.5);
      return UsageData(
        id: 'usage_${30 - index}',
        date: date,
        downloadUsage: baseUsage + (10 + index * 1.2),
        uploadUsage: baseUsage * 0.3 + (5 + index * 0.8),
        totalUsage: baseUsage + (15 + index * 2),
        speed: 95 + (index % 10),
      );
    });
  }

  static List<Bill> getSampleBills() {
    final now = DateTime.now();
    return [
      Bill(
        id: 'bill_001',
        issueDate: DateTime(now.year, now.month, 1),
        dueDate: DateTime(now.year, now.month, 25),
        amount: 250.0,
        status: 'pending',
        subscriptionName: 'Premium',
      ),
      Bill(
        id: 'bill_002',
        issueDate: DateTime(now.year, now.month - 1, 1),
        dueDate: DateTime(now.year, now.month - 1, 25),
        amount: 250.0,
        status: 'paid',
        subscriptionName: 'Premium',
      ),
      Bill(
        id: 'bill_003',
        issueDate: DateTime(now.year, now.month - 2, 1),
        dueDate: DateTime(now.year, now.month - 2, 25),
        amount: 250.0,
        status: 'paid',
        subscriptionName: 'Premium',
      ),
    ];
  }

  // Local storage methods
  static Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  static Future<User?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    if (userJson != null) {
      return User.fromJson(jsonDecode(userJson));
    }
    return null;
  }

  static Future<void> saveSubscriptions(List<Subscription> subscriptions) async {
    final prefs = await SharedPreferences.getInstance();
    final subscriptionsJson = subscriptions.map((s) => s.toJson()).toList();
    await prefs.setString(_subscriptionsKey, jsonEncode(subscriptionsJson));
  }

  static Future<List<Subscription>> getSubscriptions() async {
    final prefs = await SharedPreferences.getInstance();
    final subscriptionsJson = prefs.getString(_subscriptionsKey);
    if (subscriptionsJson != null) {
      final List<dynamic> jsonList = jsonDecode(subscriptionsJson);
      return jsonList.map((json) => Subscription.fromJson(json)).toList();
    }
    return getSampleSubscriptions();
  }

  static Future<void> initializeSampleData() async {
    final user = await getUser();
    if (user == null) {
      await saveUser(getSampleUser());
      await saveSubscriptions(getSampleSubscriptions());
    }
  }
}
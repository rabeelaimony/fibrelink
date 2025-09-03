import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: const Text(
          'الدعم والمساعدة',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.primary.withValues(alpha: 0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.headset_mic, color: Colors.white, size: 32),
                  const SizedBox(height: 12),
                  Text(
                    'نحن هنا لمساعدتك',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'تواصل معنا على مدار الساعة',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'طرق التواصل',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            _buildContactCard(
              context,
              icon: Icons.phone,
              title: 'المكالمات',
              subtitle: 'اتصل بنا مجاناً',
              value: '8001234567',
              color: Colors.green,
              onTap: () => _showCallDialog(context),
            ),
            const SizedBox(height: 12),
            _buildContactCard(
              context,
              icon: Icons.chat_bubble_outline,
              title: 'الدردشة المباشرة',
              subtitle: 'تحدث مع أحد المختصين',
              value: 'متاح الآن',
              color: Colors.blue,
              onTap: () => _showChatDialog(context),
            ),
            const SizedBox(height: 12),
            _buildContactCard(
              context,
              icon: Icons.email_outlined,
              title: 'البريد الإلكتروني',
              subtitle: 'أرسل استفسارك',
              value: 'support@fibrelink.sa',
              color: Colors.orange,
              onTap: () => _showEmailDialog(context),
            ),
            const SizedBox(height: 12),
            _buildContactCard(
              context,
              icon: Icons.location_on_outlined,
              title: 'فروعنا',
              subtitle: 'زر أقرب فرع إليك',
              value: 'اعرض المواقع',
              color: Colors.purple,
              onTap: () => _showBranchesDialog(context),
            ),
            const SizedBox(height: 24),
            Text(
              'الأسئلة الشائعة',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            _buildFAQSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      width: double.infinity,
      child: Material(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      value,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFAQSection(BuildContext context) {
    final faqs = [
      {'question': 'كيف يمكنني تغيير باقتي؟', 'answer': 'يمكنك تغيير الباقة من خلال قسم الباقات في التطبيق أو التواصل مع خدمة العملاء.'},
      {'question': 'ماذا أفعل في حالة انقطاع الإنترنت؟', 'answer': 'تحقق من الاتصالات أولاً، ثم أعد تشغيل الراوتر. إذا استمرت المشكلة اتصل بنا.'},
      {'question': 'كيف يمكنني دفع الفاتورة؟', 'answer': 'يمكنك الدفع من خلال التطبيق، الموقع الإلكتروني، أو فروعنا.'},
      {'question': 'هل يمكنني إلغاء الاشتراك؟', 'answer': 'نعم، يمكنك إلغاء الاشتراك بإشعار مسبق 30 يوم.'},
    ];

    return Column(
      children: faqs.map((faq) {
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          child: ExpansionTile(
            title: Text(
              faq['question']!,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  faq['answer']!,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  void _showCallDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('الاتصال بخدمة العملاء'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('رقم خدمة العملاء المجاني:'),
              SizedBox(height: 8),
              SelectableText(
                '8001234567',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text('متاح 24/7'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('إغلاق'),
            ),
          ],
        );
      },
    );
  }

  void _showChatDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('الدردشة المباشرة'),
          content: const Text('هذه الميزة قيد التطوير وستكون متاحة قريباً.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('حسناً'),
            ),
          ],
        );
      },
    );
  }

  void _showEmailDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('البريد الإلكتروني'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('أرسل استفسارك إلى:'),
              SizedBox(height: 8),
              SelectableText(
                'support@fibrelink.sa',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text('سنرد عليك خلال 24 ساعة'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('إغلاق'),
            ),
          ],
        );
      },
    );
  }

  void _showBranchesDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('فروعنا'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('• الرياض - شارع الملك فهد'),
              Text('• جدة - شارع التحلية'),
              Text('• الدمام - الكورنيش'),
              Text('• الخبر - العليا'),
              SizedBox(height: 16),
              Text('جميع الفروع مفتوحة من 9 صباحاً إلى 9 مساءً'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('إغلاق'),
            ),
          ],
        );
      },
    );
  }
}
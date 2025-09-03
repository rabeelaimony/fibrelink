import 'package:flutter/material.dart';

class QuickActionsWidget extends StatelessWidget {
  const QuickActionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      ActionItem(
        icon: Icons.payment,
        label: 'دفع الفاتورة',
        color: Colors.blue,
        onTap: () => _showSnackBar(context, 'فتح شاشة الدفع'),
      ),
      ActionItem(
        icon: Icons.upgrade,
        label: 'ترقية الباقة',
        color: Colors.green,
        onTap: () => _showSnackBar(context, 'فتح شاشة ترقية الباقة'),
      ),
      ActionItem(
        icon: Icons.support_agent,
        label: 'الدعم الفني',
        color: Colors.orange,
        onTap: () => _showSnackBar(context, 'فتح شاشة الدعم الفني'),
      ),
      ActionItem(
        icon: Icons.speed_outlined,
        label: 'اختبار السرعة',
        color: Colors.purple,
        onTap: () => _showSpeedTestDialog(context),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'الإجراءات السريعة',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.2,
          ),
          itemCount: actions.length,
          itemBuilder: (context, index) {
            final action = actions[index];
            return Material(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                onTap: action.onTap,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: action.color.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          action.icon,
                          color: action.color,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        action.label,
                        style: Theme.of(context).textTheme.titleSmall,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showSpeedTestDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('اختبار السرعة'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              const Text('جارٍ اختبار السرعة...'),
              const SizedBox(height: 16),
              Text(
                'هذه ميزة تجريبية',
                style: Theme.of(context).textTheme.bodySmall,
              ),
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

class ActionItem {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const ActionItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
}
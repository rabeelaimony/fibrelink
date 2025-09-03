import 'package:flutter/material.dart';

class SpeedSettingsScreen extends StatefulWidget {
  const SpeedSettingsScreen({super.key});

  @override
  State<SpeedSettingsScreen> createState() => _SpeedSettingsScreenState();
}

class _SpeedSettingsScreenState extends State<SpeedSettingsScreen> {
  String currentSpeed = '50';
  String selectedSpeed = '50';
  
  final List<SpeedPlan> speedPlans = [
    SpeedPlan(
      speed: '25',
      price: 15000,
      description: 'مناسب للاستخدام الأساسي',
      features: ['تصفح الإنترنت', 'الرسائل', 'المكالمات الصوتية'],
    ),
    SpeedPlan(
      speed: '50',
      price: 25000,
      description: 'مناسب للاستخدام المتوسط',
      features: ['تصفح الإنترنت', 'مشاهدة الفيديو HD', 'الألعاب الخفيفة'],
      isCurrent: true,
    ),
    SpeedPlan(
      speed: '100',
      price: 40000,
      description: 'مناسب للاستخدام الثقيل',
      features: ['مشاهدة 4K', 'الألعاب المتقدمة', 'تحميل سريع'],
    ),
    SpeedPlan(
      speed: '200',
      price: 65000,
      description: 'الأسرع المتاح',
      features: ['تدفق متعدد 4K', 'العمل من المنزل', 'أقصى أداء'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('تعديل السرعة'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCurrentSpeedCard(),
            const SizedBox(height: 20),
            _buildSpeedTestCard(),
            const SizedBox(height: 20),
            _buildSpeedPlansSection(),
            const SizedBox(height: 20),
            _buildUpgradeButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentSpeedCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF1E3A8A),
            const Color(0xFF3B82F6),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Text(
            'السرعة الحالية',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                currentSpeed,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Mbps',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'باقة الإنترنت الأساسية',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpeedTestCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.speed_outlined,
                  color: Color(0xFF10B981),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'اختبار السرعة',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildSpeedMetric('التحميل', '47.2 Mbps', Icons.download_outlined),
              ),
              Container(width: 1, height: 40, color: Colors.grey[300]),
              Expanded(
                child: _buildSpeedMetric('الرفع', '12.8 Mbps', Icons.upload_outlined),
              ),
              Container(width: 1, height: 40, color: Colors.grey[300]),
              Expanded(
                child: _buildSpeedMetric('التأخير', '23 ms', Icons.timer_outlined),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _runSpeedTest,
              icon: const Icon(Icons.play_arrow),
              label: const Text('إجراء اختبار جديد'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF1E3A8A),
                side: const BorderSide(color: Color(0xFF1E3A8A)),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpeedMetric(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF1E3A8A), size: 20),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildSpeedPlansSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF1E3A8A).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.settings_ethernet_outlined,
                color: Color(0xFF1E3A8A),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'خطط السرعة المتاحة',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...speedPlans.map((plan) => _buildSpeedPlanCard(plan)).toList(),
      ],
    );
  }

  Widget _buildSpeedPlanCard(SpeedPlan plan) {
    final isSelected = selectedSpeed == plan.speed;
    final isCurrent = plan.isCurrent;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCurrent 
              ? const Color(0xFF10B981)
              : isSelected 
                  ? const Color(0xFF1E3A8A)
                  : Colors.grey[300]!,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isCurrent
                      ? const Color(0xFF10B981).withValues(alpha: 0.1)
                      : const Color(0xFF1E3A8A).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${plan.speed} Mbps',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isCurrent ? const Color(0xFF10B981) : const Color(0xFF1E3A8A),
                  ),
                ),
              ),
              const Spacer(),
              if (isCurrent)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'الحالية',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              if (!isCurrent)
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSpeed = plan.speed;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? const Color(0xFF1E3A8A) : Colors.grey[400]!,
                        width: 2,
                      ),
                    ),
                    child: isSelected
                        ? const Icon(
                            Icons.check,
                            color: Color(0xFF1E3A8A),
                            size: 16,
                          )
                        : const SizedBox(width: 16, height: 16),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            plan.description,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: plan.features.map((feature) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                feature,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black87,
                ),
              ),
            )).toList(),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${plan.price} ل.س / شهرياً',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isCurrent ? const Color(0xFF10B981) : const Color(0xFF1E3A8A),
                ),
              ),
              if (!isCurrent && int.parse(plan.speed) > int.parse(currentSpeed))
                Text(
                  '+${plan.price - speedPlans.firstWhere((p) => p.isCurrent).price} ل.س',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.orange,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUpgradeButton() {
    final selectedPlan = speedPlans.firstWhere((plan) => plan.speed == selectedSpeed);
    final currentPlan = speedPlans.firstWhere((plan) => plan.isCurrent);
    final isUpgrade = int.parse(selectedSpeed) > int.parse(currentSpeed);
    final isDowngrade = int.parse(selectedSpeed) < int.parse(currentSpeed);
    
    if (selectedSpeed == currentSpeed) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _confirmSpeedChange,
        style: ElevatedButton.styleFrom(
          backgroundColor: isUpgrade ? const Color(0xFF1E3A8A) : Colors.orange,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Text(
          isUpgrade 
              ? 'ترقية إلى ${selectedSpeed} Mbps (${selectedPlan.price - currentPlan.price}+ ل.س)'
              : 'تخفيض إلى ${selectedSpeed} Mbps (${currentPlan.price - selectedPlan.price}- ل.س)',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  void _runSpeedTest() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('جاري إجراء اختبار السرعة...'),
              ],
            ),
          ),
        ),
      ),
    );

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم إجراء اختبار السرعة بنجاح'),
          backgroundColor: Color(0xFF10B981),
        ),
      );
    });
  }

  void _confirmSpeedChange() {
    final selectedPlan = speedPlans.firstWhere((plan) => plan.speed == selectedSpeed);
    final currentPlan = speedPlans.firstWhere((plan) => plan.isCurrent);
    final isUpgrade = int.parse(selectedSpeed) > int.parse(currentSpeed);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isUpgrade ? 'تأكيد الترقية' : 'تأكيد التخفيض'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('من: ${currentSpeed} Mbps (${currentPlan.price} ل.س)'),
            Text('إلى: ${selectedSpeed} Mbps (${selectedPlan.price} ل.س)'),
            const SizedBox(height: 8),
            Text('الفرق: ${isUpgrade ? '+' : '-'}${(selectedPlan.price - currentPlan.price).abs()} ل.س شهرياً'),
            const SizedBox(height: 16),
            const Text('هل أنت متأكد من المتابعة؟'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _processSpeedChange();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E3A8A),
              foregroundColor: Colors.white,
            ),
            child: const Text('تأكيد'),
          ),
        ],
      ),
    );
  }

  void _processSpeedChange() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context);
      setState(() {
        currentSpeed = selectedSpeed;
        // Update the plans to reflect new current speed
        for (var plan in speedPlans) {
          plan.isCurrent = plan.speed == selectedSpeed;
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم تحديث السرعة بنجاح!'),
          backgroundColor: Color(0xFF10B981),
        ),
      );
    });
  }
}

class SpeedPlan {
  final String speed;
  final int price;
  final String description;
  final List<String> features;
  bool isCurrent;

  SpeedPlan({
    required this.speed,
    required this.price,
    required this.description,
    required this.features,
    this.isCurrent = false,
  });
}
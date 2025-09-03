import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:fibrelink/models/usage_model.dart';

class UsageChartWidget extends StatefulWidget {
  final List<UsageData> usageData;

  const UsageChartWidget({
    super.key,
    required this.usageData,
  });

  @override
  State<UsageChartWidget> createState() => _UsageChartWidgetState();
}

class _UsageChartWidgetState extends State<UsageChartWidget> {
  int selectedPeriod = 7; // Default to 7 days

  @override
  Widget build(BuildContext context) {
    final filteredData = widget.usageData.take(selectedPeriod).toList();
    
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('استخدام البيانات (GB)'),
            DropdownButton<int>(
              value: selectedPeriod,
              underline: const SizedBox(),
              items: const [
                DropdownMenuItem(value: 7, child: Text('7 أيام')),
                DropdownMenuItem(value: 14, child: Text('14 يوم')),
                DropdownMenuItem(value: 30, child: Text('30 يوم')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedPeriod = value;
                  });
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: 20,
                getDrawingHorizontalLine: (value) => FlLine(
                  color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
                  strokeWidth: 1,
                ),
              ),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 40,
                    interval: 20,
                    getTitlesWidget: (value, meta) {
                      return Text(
                        '${value.toInt()}GB',
                        style: Theme.of(context).textTheme.bodySmall,
                      );
                    },
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 30,
                    interval: selectedPeriod == 7 ? 1 : selectedPeriod == 14 ? 2 : 5,
                    getTitlesWidget: (value, meta) {
                      final index = value.toInt();
                      if (index >= 0 && index < filteredData.length) {
                        final date = filteredData[index].date;
                        return Text(
                          '${date.day}/${date.month}',
                          style: Theme.of(context).textTheme.bodySmall,
                        );
                      }
                      return const Text('');
                    },
                  ),
                ),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: filteredData.asMap().entries.map((entry) {
                    return FlSpot(entry.key.toDouble(), entry.value.totalUsage);
                  }).toList(),
                  isCurved: true,
                  curveSmoothness: 0.3,
                  color: Theme.of(context).colorScheme.primary,
                  barWidth: 3,
                  isStrokeCapRound: true,
                  dotData: FlDotData(
                    show: true,
                    getDotPainter: (spot, percent, barData, index) =>
                        FlDotCirclePainter(
                      radius: 4,
                      color: Theme.of(context).colorScheme.primary,
                      strokeWidth: 2,
                      strokeColor: Theme.of(context).colorScheme.surface,
                    ),
                  ),
                  belowBarData: BarAreaData(
                    show: true,
                    color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                  ),
                ),
              ],
              lineTouchData: LineTouchData(
                enabled: true,
                touchTooltipData: LineTouchTooltipData(
                  getTooltipItems: (touchedSpots) {
                    return touchedSpots.map((spot) {
                      final date = filteredData[spot.x.toInt()].date;
                      return LineTooltipItem(
                        '${date.day}/${date.month}\n${spot.y.toStringAsFixed(1)} GB',
                        TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    }).toList();
                  },
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        _buildUsageStats(filteredData),
      ],
    );
  }

  Widget _buildUsageStats(List<UsageData> data) {
    final totalUsage = data.fold<double>(0, (sum, item) => sum + item.totalUsage);
    final avgUsage = data.isNotEmpty ? totalUsage / data.length : 0;
    final maxUsage = data.isNotEmpty ? data.map((e) => e.totalUsage).reduce((a, b) => a > b ? a : b) : 0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildStatCard(
          'المجموع',
          '${totalUsage.toStringAsFixed(1)} GB',
          Colors.blue,
        ),
        _buildStatCard(
          'المتوسط',
          '${avgUsage.toStringAsFixed(1)} GB',
          Colors.green,
        ),
        _buildStatCard(
          'الأعلى',
          '${maxUsage.toStringAsFixed(1)} GB',
          Colors.orange,
        ),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
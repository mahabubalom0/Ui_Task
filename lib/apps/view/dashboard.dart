import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart'; // Chart প্যাকেজ

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1A),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(child: Icon(Icons.menu)),
                  ),
                  const Text(
                    'Dashboard',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  _buildNotificationIcon(),
                ],
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: _buildStatusCard(
                      '12',
                      'Clocked In',
                      Icons.check_circle_outline,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildStatusCard(
                      '09',
                      'On Break',
                      Icons.timer_outlined,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildStatusCard(
                      '04',
                      'Clocked Out',
                      Icons.exit_to_app_outlined,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  height: 40,

                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: 'View By',
                      style: GoogleFonts.inter(fontSize: 14),
                      icon: const Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.grey,
                      ),
                      items:
                          <String>[
                            'View By',
                            'Today',
                            'Pay Period',
                            'Weekly',
                            'Monthly',
                          ].map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                            );
                          }).toList(),
                      onChanged: (_) {},
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),

              _buildGraphCard(
                value: '12.00 hrs',
                subtitle: 'Total hours - Pay Period',
                gradientColors: [Colors.grey.shade400, Colors.grey.shade700],
              ),
              const SizedBox(height: 20),

              _buildGraphCard(
                value: '\$8.80',
                subtitle: 'Total costs - Pay Period',
                gradientColors: [
                  Colors.green.shade400,
                  Colors.green.shade700,
                ],
              ),
              const SizedBox(height: 20),

              _buildGraphCard(
                value: '0.00 hrs - \$0.00',
                subtitle: 'Overtime hours & costs - Pay Period',
                gradientColors: [
                  Colors.orange.shade400,
                  Colors.orange.shade700,
                ], // ওভারটাইম বোঝাতে কমলা রঙ
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationIcon() {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          Positioned(
            top: 5,
            right: 5,
            child: Container(
              height: 8,
              width: 8,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 9,
            top: 8.5,
            child: const Icon(
              Icons.notifications_none,
              color: Colors.grey,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(String value, String label, IconData icon) {
    return Container(
      height: 87,
      width: 115.33,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildGraphCard({
    required String value,
    required String subtitle,
    required List<Color> gradientColors,
  }) {
    return Container(
      height: 279,

      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Color(0xff1D1D1D),
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.grey,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(
            height: 120,
            child: LineChart(_buildChartData(gradientColors)),
          ),
          const SizedBox(height: 10),

          _buildMonthLabels(),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  LineChartData _buildChartData(List<Color> gradientColors) {
    return LineChartData(
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        getDrawingHorizontalLine: (value) =>
            const FlLine(color: Colors.white10, strokeWidth: 1),
      ),
      titlesData: const FlTitlesData(
        show: false,
      ),
      borderData: FlBorderData(show: false),
      minX: 0,
      maxX: 6,
      minY: 0,
      maxY: 10,
      lineBarsData: [
        LineChartBarData(
          spots: const [
            FlSpot(0, 2),
            FlSpot(1, 8),
            FlSpot(2, 4),
            FlSpot(3, 3),
            FlSpot(4, 7),
            FlSpot(5, 5),
            FlSpot(6, 4),
          ],
          isCurved: true,
          gradient: LinearGradient(colors: gradientColors),
          barWidth: 3,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: gradientColors
                  .map((color) => color.withOpacity(0.1))
                  .toList(),
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMonthLabels() {
    final List<String> months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: months
            .map(
              (month) => Text(
                month,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            )
            .toList(),
      ),
    );
  }
}

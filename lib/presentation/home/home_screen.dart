import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/text_styles.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.asset(
            'asset/background_home.png',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(color: AppColors.background);
            },
          ),
          
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 24),
                  _buildTopSection(),
                  const SizedBox(height: 16),
                  _buildActionCards(),
                  const SizedBox(height: 16),
                  _buildInfoCards(),
                  const SizedBox(height: 16),
                  _buildHistoryCard(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Selamat Datang,', style: AppTextStyles.subtitle),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text('Akhdan Fadhilah', style: AppTextStyles.title),
                  const SizedBox(width: 4),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryCyan,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Analisis Klasifikasi Tandan Buah Sawit\ndengan CNN & Grad-CAM',
                style: AppTextStyles.bodySmall,
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground.withOpacity(0.5),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: IconButton(
            icon: const Icon(LucideIcons.settings, color: AppColors.textPrimary),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildTopSection() {
    return Row(
      children: [
        // Model Aktif Card
        Expanded(
          flex: 5,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardBackground.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.primaryCyan.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(LucideIcons.box, color: AppColors.textSecondary, size: 16),
                    const SizedBox(width: 8),
                    Text('MODEL AKTIF', style: AppTextStyles.cardTitle),
                  ],
                ),
                const SizedBox(height: 16),
                Text('ResNet50', style: AppTextStyles.titleMedium),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.success.withOpacity(0.5)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(LucideIcons.check, color: AppColors.success, size: 12),
                      const SizedBox(width: 4),
                      Text('Loaded', style: AppTextStyles.label.copyWith(color: AppColors.success)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _buildModelDetailRow(LucideIcons.maximize, 'Input Size', '224 x 224 RGB'),
                const SizedBox(height: 12),
                _buildModelDetailRow(LucideIcons.target, 'Accuracy', '97.82 %'),
                const SizedBox(height: 12),
                _buildModelDetailRow(LucideIcons.activity, 'F1-Score', '96.91 %'),
                const SizedBox(height: 12),
                _buildModelDetailRow(LucideIcons.calendar, 'Last Updated', '20 Mei 2025'),
                const SizedBox(height: 16),
                Divider(color: AppColors.cardBorder),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Detail Model', style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
                    const Icon(LucideIcons.chevronRight, color: AppColors.textSecondary, size: 16),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        // Right Side Image (Circle Logo)
        Expanded(
          flex: 4,
          child: AspectRatio(
            aspectRatio: 1,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  'asset/circle_logo_out.png',
                  errorBuilder: (_, error, stackTrace) => const SizedBox(),
                ),
                Image.asset(
                  'asset/logo.png',
                  errorBuilder: (_, error, stackTrace) => const Icon(LucideIcons.image, size: 50, color: AppColors.primaryCyan),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildModelDetailRow(IconData icon, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: AppColors.primaryCyan, size: 14),
            const SizedBox(width: 8),
            Text(label, style: AppTextStyles.bodySmall),
          ],
        ),
        Text(value, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary)),
      ],
    );
  }

  Widget _buildActionCards() {
    return Row(
      children: [
        Expanded(
          child: _buildActionCard(
            title: 'AMBIL FOTO',
            subtitle: 'Gunakan kamera untuk mengambil gambar',
            icon: LucideIcons.camera,
            color: AppColors.primaryCyan,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildActionCard(
            title: 'PILIH DARI GALERI',
            subtitle: 'Pilih gambar dari galeri perangkat Anda',
            icon: LucideIcons.image,
            color: AppColors.primaryOrange,
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground.withOpacity(0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.5)),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 20,
            spreadRadius: -5,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: color),
              boxShadow: [
                BoxShadow(color: color.withOpacity(0.2), blurRadius: 10, spreadRadius: 2),
              ],
            ),
            child: Icon(icon, color: color, size: 32),
          ),
          const SizedBox(height: 16),
          Text(title, style: AppTextStyles.cardTitle, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(subtitle, style: AppTextStyles.bodySmall, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(LucideIcons.chevronRight, color: AppColors.background, size: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCards() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Dataset Card
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardBackground.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(LucideIcons.pieChart, color: AppColors.primaryCyan, size: 16),
                    const SizedBox(width: 8),
                    Text('DATASET', style: AppTextStyles.cardTitle),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Total Data', style: AppTextStyles.bodySmall),
                        Text('1.280', style: AppTextStyles.titleMedium),
                        Text('Gambar', style: AppTextStyles.bodySmall.copyWith(fontSize: 10)),
                      ],
                    ),
                    SizedBox(
                      width: 60,
                      height: 60,
                      child: PieChart(
                        PieChartData(
                          sectionsSpace: 2,
                          centerSpaceRadius: 15,
                          sections: [
                            PieChartSectionData(color: Colors.blue, value: 25, radius: 15, showTitle: false),
                            PieChartSectionData(color: Colors.orange, value: 25, radius: 15, showTitle: false),
                            PieChartSectionData(color: Colors.cyan, value: 25, radius: 15, showTitle: false),
                            PieChartSectionData(color: Colors.purple, value: 25, radius: 15, showTitle: false),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildDatasetRow(Colors.blue, 'Mentah', '320'),
                const SizedBox(height: 8),
                _buildDatasetRow(Colors.orange, 'Matang', '320'),
                const SizedBox(height: 8),
                _buildDatasetRow(Colors.cyan, 'Lewat Matang', '320'),
                const SizedBox(height: 8),
                _buildDatasetRow(Colors.purple, 'Busuk', '320'),
                const SizedBox(height: 16),
                Divider(color: AppColors.cardBorder),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Lihat Detail Dataset', style: AppTextStyles.bodySmall),
                    const Icon(LucideIcons.chevronRight, color: AppColors.textSecondary, size: 16),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        // Metode Penanganan Card
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardBackground.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(LucideIcons.layers, color: AppColors.primaryCyan, size: 16),
                    const SizedBox(width: 8),
                    Text('METODE PENANGANAN', style: AppTextStyles.cardTitle),
                  ],
                ),
                const SizedBox(height: 20),
                _buildMethodRow(LucideIcons.users, Colors.blue, 'Baseline (Tanpa Penanganan)'),
                const SizedBox(height: 16),
                _buildMethodRow(LucideIcons.shuffle, Colors.orange, 'Random Oversampling'),
                const SizedBox(height: 16),
                _buildMethodRow(LucideIcons.minimize2, Colors.green, 'Random Undersampling'),
                const SizedBox(height: 16),
                _buildMethodRow(LucideIcons.sparkles, Colors.purple, 'Augmentasi'),
                const SizedBox(height: 28),
                Divider(color: AppColors.cardBorder),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Tentang Metode', style: AppTextStyles.bodySmall),
                    const Icon(LucideIcons.chevronRight, color: AppColors.textSecondary, size: 16),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDatasetRow(Color color, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
            const SizedBox(width: 8),
            Text(label, style: AppTextStyles.bodySmall),
          ],
        ),
        Text(value, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary)),
      ],
    );
  }

  Widget _buildMethodRow(IconData icon, Color color, String label) {
    return Row(
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 8),
        Expanded(child: Text(label, style: AppTextStyles.bodySmall)),
      ],
    );
  }

  Widget _buildHistoryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground.withOpacity(0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.background,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: const Icon(LucideIcons.clock, color: AppColors.primaryCyan),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('RIWAYAT ANALISIS', style: AppTextStyles.cardTitle),
                const SizedBox(height: 4),
                Text('Lihat dan bandingkan hasil analisis sebelumnya', style: AppTextStyles.bodySmall.copyWith(fontSize: 10)),
              ],
            ),
          ),
          SizedBox(
            width: 80,
            height: 30,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 1),
                      FlSpot(1, 1.5),
                      FlSpot(2, 1.4),
                      FlSpot(3, 3.4),
                      FlSpot(4, 2),
                      FlSpot(5, 2.2),
                      FlSpot(6, 1.8),
                    ],
                    isCurved: true,
                    color: AppColors.primaryCyan.withOpacity(0.5),
                    barWidth: 2,
                    isStrokeCapRound: true,
                    dotData: FlDotData(show: true, getDotPainter: (spot, percent, barData, index) {
                      return FlDotCirclePainter(radius: 2, color: AppColors.primaryCyan, strokeWidth: 0);
                    }),
                    belowBarData: BarAreaData(show: false),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          const Icon(LucideIcons.chevronRight, color: AppColors.textSecondary),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        border: Border(top: BorderSide(color: AppColors.cardBorder)),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: AppColors.primaryCyan,
        unselectedItemColor: AppColors.textSecondary,
        selectedLabelStyle: AppTextStyles.label.copyWith(color: AppColors.primaryCyan),
        unselectedLabelStyle: AppTextStyles.label,
        items: [
          _buildNavItem(LucideIcons.home, 'Home', 0),
          _buildNavItem(LucideIcons.clock, 'History', 1),
          _buildNavItem(LucideIcons.info, 'About', 2),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(IconData icon, String label, int index) {
    bool isSelected = _currentIndex == index;
    return BottomNavigationBarItem(
      icon: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isSelected)
            Container(
              width: 40,
              height: 3,
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: AppColors.primaryCyan,
                borderRadius: BorderRadius.circular(2),
                boxShadow: [
                  BoxShadow(color: AppColors.primaryCyan.withOpacity(0.5), blurRadius: 8, spreadRadius: 1),
                ],
              ),
            )
          else
            const SizedBox(height: 11),
          Icon(icon),
        ],
      ),
      label: label,
    );
  }
}

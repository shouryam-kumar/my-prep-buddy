import 'dart:math';
import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:go_router/go_router.dart';

class MockProfileScreen extends StatelessWidget {
  const MockProfileScreen({super.key});

  int _calculateLevel(int xp) {
    return (sqrt(xp) / 5).floor() + 1; // Simple progression curve
  }

  String _getTitleForLevel(int level) {
    if (level < 5) return 'Novice Aspirant';
    if (level < 10) return 'Dedicated Scholar';
    if (level < 20) return 'Tactical Expert';
    if (level < 30) return 'Master Strategist';
    return 'Prep OS Legend';
  }

  @override
  Widget build(BuildContext context) {
    // Simulated data
    const int totalXp = 3450;
    final int level = _calculateLevel(totalXp);
    final String title = _getTitleForLevel(level);
    
    // Level progress calculation
    final int currentLevelBaseXp = pow((level - 1) * 5, 2).toInt();
    final int nextLevelBaseXp = pow(level * 5, 2).toInt();
    final int xpIntoLevel = totalXp - currentLevelBaseXp;
    final int xpRequiredForNextLevel = nextLevelBaseXp - currentLevelBaseXp;
    final double levelProgress = xpIntoLevel / xpRequiredForNextLevel;

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: const Text('New Gamified Profile'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignSystem.padding),
        child: Column(
          children: [
            // 1. Gamer Tag Header
            _buildGamerTag(level, title, levelProgress),
            
            const SizedBox(height: 32),
            
            // 2. The Stat Bar
            _buildStatBar(),
            
            const SizedBox(height: 32),
            
            // 3. Consistency Heatmap
            _buildSectionHeader('Consistency Heatmap'),
            const SizedBox(height: 16),
            _buildHeatmap(),
            
            const SizedBox(height: 32),
            
            // 4. Combat Record
            _buildSectionHeader('Combat Record'),
            const SizedBox(height: 16),
            _buildCombatRecord(),
            
            const SizedBox(height: 40),
            
            // Share Brag Card Action
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.share, color: Colors.white),
                label: const Text('SHARE BRAG CARD', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.1)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: DesignSystem.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGamerTag(int level, String title, double progress) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 120,
              height: 120,
              child: CircularProgressIndicator(
                value: progress,
                backgroundColor: Colors.white.withValues(alpha: 0.05),
                color: DesignSystem.accent,
                strokeWidth: 6,
              ),
            ),
            const CircleAvatar(
              radius: 50,
              backgroundColor: DesignSystem.primary,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            Positioned(
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: DesignSystem.accent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: DesignSystem.background, width: 2),
                ),
                child: Text('LVL $level', style: const TextStyle(color: DesignSystem.background, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Shouryam Kumar',
          style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.military_tech, color: DesignSystem.warning, size: 16),
            const SizedBox(width: 4),
            Text(
              title.toUpperCase(),
              style: TextStyle(color: DesignSystem.warning, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.1),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text('Member since Jan 2024', style: TextStyle(color: Colors.white54, fontSize: 10)),
        ),
      ],
    );
  }

  Widget _buildStatBar() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatItem('3,450', 'Total XP', Icons.stars, DesignSystem.accent),
          Container(width: 1, height: 40, color: Colors.white10),
          _buildStatItem('14', 'Day Streak', Icons.local_fire_department, DesignSystem.warning),
          Container(width: 1, height: 40, color: Colors.white10),
          _buildStatItem('12', 'Mock Tests', Icons.assignment, DesignSystem.primary),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11)),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildHeatmap() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Last 30 Days Activity', style: TextStyle(color: Colors.white54, fontSize: 12)),
          const SizedBox(height: 16),
          // Simulated Heatmap Grid (7 days per column, 4+ columns)
          SizedBox(
            height: 120, // 7 boxes * 12px + 6 gaps * 4px
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 8, // 8 weeks roughly
              itemBuilder: (context, colIndex) {
                return Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(7, (rowIndex) {
                      // Generate some random intensity
                      final random = Random((colIndex * 7) + rowIndex);
                      final intensity = random.nextDouble();
                      Color boxColor = Colors.white.withValues(alpha: 0.05);
                      
                      // Make the recent days (rightmost columns) have more activity
                      if (colIndex > 5 && intensity > 0.3) {
                         boxColor = DesignSystem.primary.withValues(alpha: 0.4 + (intensity * 0.6));
                      } else if (intensity > 0.7) {
                         boxColor = DesignSystem.primary.withValues(alpha: 0.3 + (intensity * 0.5));
                      }
                      
                      return Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: boxColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Text('Less', style: TextStyle(color: Colors.white54, fontSize: 10)),
              const SizedBox(width: 8),
              _buildLegendBox(Colors.white.withValues(alpha: 0.05)),
              const SizedBox(width: 4),
              _buildLegendBox(DesignSystem.primary.withValues(alpha: 0.4)),
              const SizedBox(width: 4),
              _buildLegendBox(DesignSystem.primary.withValues(alpha: 0.7)),
              const SizedBox(width: 4),
              _buildLegendBox(DesignSystem.primary),
              const SizedBox(width: 8),
              const Text('More', style: TextStyle(color: Colors.white54, fontSize: 10)),
            ],
          )
        ],
      ),
    );
  }
  
  Widget _buildLegendBox(Color color) {
    return Container(width: 10, height: 10, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)));
  }

  Widget _buildCombatRecord() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: DesignSystem.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: DesignSystem.primary.withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.arrow_upward, color: DesignSystem.primary),
                const SizedBox(height: 8),
                const Text('Top Strength', style: TextStyle(color: Colors.white54, fontSize: 11)),
                const SizedBox(height: 4),
                const Text('Reasoning', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 8),
                Text('94% Accuracy', style: TextStyle(color: DesignSystem.primary, fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: DesignSystem.error.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: DesignSystem.error.withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.arrow_downward, color: DesignSystem.error),
                const SizedBox(height: 8),
                const Text('Top Weakness', style: TextStyle(color: Colors.white54, fontSize: 11)),
                const SizedBox(height: 4),
                const Text('Geography', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 8),
                Text('32% Accuracy', style: TextStyle(color: DesignSystem.error, fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

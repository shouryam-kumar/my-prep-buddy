import 'package:flutter/material.dart';
import 'package:exam_prep_os/theme/design_system.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text('Leaderboard', style: DesignSystem.interFont.copyWith(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Top 3 Podium
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildPodiumItem('Rahul S.', '2', '1420 pts', 80),
                const SizedBox(width: 20),
                _buildPodiumItem('Shouryam', '1', '1580 pts', 110, isPrimary: true),
                const SizedBox(width: 20),
                _buildPodiumItem('Anjali K.', '3', '1390 pts', 70),
              ],
            ),
          ),
          
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(DesignSystem.padding),
              decoration: const BoxDecoration(
                color: DesignSystem.surface,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              ),
              child: ListView(
                children: [
                  Text('GLOBAL RANKING', style: DesignSystem.interFont.copyWith(color: DesignSystem.onSurfaceVariant, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.2)),
                  const SizedBox(height: 16),
                  _buildRankTile('4', 'Amit P.', '1250 pts', '15 day streak'),
                  _buildRankTile('5', 'Sriya M.', '1180 pts', '8 day streak'),
                  _buildRankTile('6', 'Vikram R.', '1100 pts', '12 day streak'),
                  _buildRankTile('7', 'Neha G.', '1050 pts', '5 day streak'),
                  _buildRankTile('8', 'Karan J.', '980 pts', '20 day streak'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPodiumItem(String name, String rank, String pts, double height, {bool isPrimary = false}) {
    return Column(
      children: [
        CircleAvatar(
          radius: isPrimary ? 35 : 25,
          backgroundColor: isPrimary ? DesignSystem.primary : Colors.white12,
          child: Text(name[0], style: TextStyle(color: Colors.white, fontSize: isPrimary ? 24 : 18, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 8),
        Text(name, style: TextStyle(color: Colors.white, fontWeight: isPrimary ? FontWeight.bold : FontWeight.normal)),
        const SizedBox(height: 12),
        Container(
          width: 60,
          height: height,
          decoration: BoxDecoration(
            color: isPrimary ? DesignSystem.primary.withValues(alpha: 0.3) : Colors.white.withValues(alpha: 0.05),
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
            border: Border.all(color: isPrimary ? DesignSystem.primary : Colors.white12),
          ),
          child: Center(
            child: Text(rank, style: TextStyle(color: isPrimary ? DesignSystem.primary : Colors.white70, fontSize: 24, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 4),
        Text(pts, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 10)),
      ],
    );
  }

  Widget _buildRankTile(String rank, String name, String pts, String streak) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          SizedBox(width: 30, child: Text(rank, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontWeight: FontWeight.bold))),
          const CircleAvatar(radius: 18, backgroundColor: Colors.white12, child: Icon(Icons.person, size: 20, color: Colors.white38)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(streak, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 10)),
              ],
            ),
          ),
          Text(pts, style: const TextStyle(color: DesignSystem.accent, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

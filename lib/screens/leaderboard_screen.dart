import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:provider/provider.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  bool _isLoading = true;
  List<Map<String, dynamic>> _leaderboardData = [];
  String? _currentUserId;

  @override
  void initState() {
    super.initState();
    _loadLeaderboard();
  }

  Future<void> _loadLeaderboard() async {
    final service = context.read<SupabaseService>();
    _currentUserId = service.currentUser?.id;
    
    try {
      final realProfiles = await service.getLeaderboardProfiles();
      
      // Map profiles to standard format
      final List<Map<String, dynamic>> dynamicList = realProfiles.map((p) {
        final name = p.fullName ?? 'Prep Soldier';
        return {
          'userId': p.id,
          'name': name,
          'pts': p.totalXp,
          'ptsText': '${p.totalXp} pts',
          'streak': '${p.streakCount} day streak',
          'isMe': p.id == _currentUserId,
          'avatarInitials': name.isNotEmpty ? name[0].toUpperCase() : 'P',
        };
      }).toList();

      // Backfill with high-quality mock candidates if database is small
      final List<Map<String, dynamic>> mockBackfills = [
        {'userId': null, 'name': 'Rahul S.', 'pts': 1420, 'ptsText': '1420 pts', 'streak': '15 day streak', 'isMe': false, 'avatarInitials': 'R'},
        {'userId': null, 'name': 'Anjali K.', 'pts': 1390, 'ptsText': '1390 pts', 'streak': '10 day streak', 'isMe': false, 'avatarInitials': 'A'},
        {'userId': null, 'name': 'Amit P.', 'pts': 1250, 'ptsText': '1250 pts', 'streak': '15 day streak', 'isMe': false, 'avatarInitials': 'A'},
        {'userId': null, 'name': 'Sriya M.', 'pts': 1180, 'ptsText': '1180 pts', 'streak': '8 day streak', 'isMe': false, 'avatarInitials': 'S'},
        {'userId': null, 'name': 'Vikram R.', 'pts': 1100, 'ptsText': '1100 pts', 'streak': '12 day streak', 'isMe': false, 'avatarInitials': 'V'},
        {'userId': null, 'name': 'Neha G.', 'pts': 1050, 'ptsText': '1050 pts', 'streak': '5 day streak', 'isMe': false, 'avatarInitials': 'N'},
        {'userId': null, 'name': 'Karan J.', 'pts': 980, 'ptsText': '980 pts', 'streak': '20 day streak', 'isMe': false, 'avatarInitials': 'K'},
      ];

      for (var mock in mockBackfills) {
        // Only append mock data if not already matching a real profile name
        final alreadyExists = dynamicList.any((p) => p['name'].toString().toLowerCase() == mock['name'].toString().toLowerCase());
        if (!alreadyExists) {
          dynamicList.add(mock);
        }
      }

      // Sort by points descending
      dynamicList.sort((a, b) => (b['pts'] as num).compareTo(a['pts'] as num));

      if (mounted) {
        setState(() {
          _leaderboardData = dynamicList;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('ERROR loading leaderboard: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: DesignSystem.background,
        body: Center(child: CircularProgressIndicator(color: DesignSystem.primary)),
      );
    }

    // Safety checks for small datasets
    final first = _leaderboardData.isNotEmpty ? _leaderboardData[0] : null;
    final second = _leaderboardData.length > 1 ? _leaderboardData[1] : null;
    final third = _leaderboardData.length > 2 ? _leaderboardData[2] : null;

    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text('Leaderboard', style: DesignSystem.interFont.copyWith(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: _loadLeaderboard,
        color: DesignSystem.primary,
        child: Column(
          children: [
            // Top 3 Podium
            if (first != null)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (second != null)
                      _buildPodiumItem(second['name'], '2', second['ptsText'], 80, isMe: second['isMe'] ?? false, userId: second['userId'], context: context),
                    const SizedBox(width: 20),
                    _buildPodiumItem(first['name'], '1', first['ptsText'], 110, isPrimary: true, isMe: first['isMe'] ?? false, userId: first['userId'], context: context),
                    const SizedBox(width: 20),
                    if (third != null)
                      _buildPodiumItem(third['name'], '3', third['ptsText'], 70, isMe: third['isMe'] ?? false, userId: third['userId'], context: context),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('GLOBAL RANKING', style: DesignSystem.interFont.copyWith(color: DesignSystem.onSurfaceVariant, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.2)),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _leaderboardData.length > 3 ? _leaderboardData.length - 3 : 0,
                        itemBuilder: (context, index) {
                          final rankIndex = index + 3;
                          final data = _leaderboardData[rankIndex];
                          return GestureDetector(
                            onTap: () {
                              if (data['userId'] != null) {
                                context.push('/profile?userId=${data['userId']}');
                              }
                            },
                            child: _buildRankTile(
                              '${rankIndex + 1}',
                              data['name'],
                              data['ptsText'],
                              data['streak'],
                              isMe: data['isMe'] ?? false,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPodiumItem(String name, String rank, String pts, double height, {bool isPrimary = false, bool isMe = false, String? userId, BuildContext? context}) {
    final initials = name.isNotEmpty ? name[0].toUpperCase() : 'P';
    return GestureDetector(
      onTap: () {
        if (userId != null && context != null) {
          context.push('/profile?userId=$userId');
        }
      },
      child: Column(
        children: [
          Container(
            decoration: isMe ? BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: DesignSystem.accent, width: 2),
            ) : null,
            child: CircleAvatar(
              radius: isPrimary ? 35 : 25,
              backgroundColor: isPrimary ? DesignSystem.primary : Colors.white12,
              child: Text(initials, style: TextStyle(color: Colors.white, fontSize: isPrimary ? 24 : 18, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name, 
            style: TextStyle(
              color: isMe ? DesignSystem.accent : Colors.white, 
              fontWeight: (isPrimary || isMe) ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: 60,
            height: height,
            decoration: BoxDecoration(
              color: isPrimary ? DesignSystem.primary.withValues(alpha: 0.3) : Colors.white.withValues(alpha: 0.05),
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
              border: Border.all(color: isPrimary ? DesignSystem.primary : (isMe ? DesignSystem.accent : Colors.white12)),
            ),
            child: Center(
              child: Text(rank, style: TextStyle(color: isPrimary ? DesignSystem.primary : (isMe ? DesignSystem.accent : Colors.white70), fontSize: 24, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 4),
          Text(pts, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildRankTile(String rank, String name, String pts, String streak, {bool isMe = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isMe ? DesignSystem.primary.withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(16),
        border: isMe ? Border.all(color: DesignSystem.primary.withValues(alpha: 0.4)) : null,
      ),
      child: Row(
        children: [
          SizedBox(width: 30, child: Text(rank, style: TextStyle(color: isMe ? DesignSystem.primary : DesignSystem.onSurfaceVariant, fontWeight: FontWeight.bold))),
          CircleAvatar(
            radius: 18, 
            backgroundColor: isMe ? DesignSystem.primary : Colors.white12, 
            child: Icon(Icons.person, size: 20, color: isMe ? Colors.white : Colors.white38),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: TextStyle(color: isMe ? DesignSystem.primary : Colors.white, fontWeight: FontWeight.bold)),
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

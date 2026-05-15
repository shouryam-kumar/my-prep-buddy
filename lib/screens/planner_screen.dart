import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/study_plan.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class PlannerScreen extends StatefulWidget {
  const PlannerScreen({super.key});

  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends State<PlannerScreen> {
  DateTime _selectedDate = DateTime.now();
  List<StudyPlan>? _plans;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPlans();
  }

  Future<void> _loadPlans() async {
    setState(() => _isLoading = true);
    final service = context.read<SupabaseService>();
    
    // Fetch plans for the selected day
    final startOfDay = DateTime(_selectedDate.year, _selectedDate.month, _selectedDate.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    
    final plans = await service.getStudyPlans(start: startOfDay, end: endOfDay);
    
    if (mounted) {
      setState(() {
        _plans = plans;
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleStatus(StudyPlan plan) async {
    final newStatus = plan.status == PlanStatus.completed ? PlanStatus.pending : PlanStatus.completed;
    final service = context.read<SupabaseService>();
    await service.updatePlanStatus(plan.id, newStatus);
    _loadPlans();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text('Mission Planner', style: DesignSystem.interFont.copyWith(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildCalendarStrip(),
          const SizedBox(height: 20),
          Expanded(
            child: _isLoading 
              ? const Center(child: CircularProgressIndicator(color: DesignSystem.primary))
              : _buildTaskList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarStrip() {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 14, // Show 2 weeks
        padding: const EdgeInsets.symmetric(horizontal: DesignSystem.padding),
        itemBuilder: (context, index) {
          final date = DateTime.now().subtract(const Duration(days: 3)).add(Duration(days: index));
          final isSelected = date.day == _selectedDate.day && date.month == _selectedDate.month;
          
          return GestureDetector(
            onTap: () {
              setState(() => _selectedDate = date);
              _loadPlans();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 60,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: isSelected ? DesignSystem.primary : DesignSystem.surface.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isSelected ? DesignSystem.primary : Colors.white10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('E').format(date).toUpperCase(),
                    style: TextStyle(color: isSelected ? Colors.white : DesignSystem.onSurfaceVariant, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date.day.toString(),
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTaskList() {
    if (_plans == null || _plans!.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(DesignSystem.padding * 2),
          child: GlassCard(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.rocket_launch, color: DesignSystem.primary, size: 48),
                const SizedBox(height: 16),
                Text(
                  'Your mission map is clean.',
                  textAlign: TextAlign.center,
                  style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Complete your core diagnostic check to auto-populate continuous, personalized daily prep milestones.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12, height: 1.4),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () => context.push('/diagnostic-test'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: DesignSystem.primary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text(
                      'TAKE DIAGNOSTIC TEST',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.1),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: DesignSystem.padding),
      itemCount: _plans!.length,
      itemBuilder: (context, index) {
        final plan = _plans![index];
        final isCompleted = plan.status == PlanStatus.completed;

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          child: GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(
                    isCompleted ? Icons.check_circle : Icons.circle_outlined,
                    color: isCompleted ? DesignSystem.accent : DesignSystem.onSurfaceVariant,
                  ),
                  onPressed: () => _toggleStatus(plan),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plan.title,
                        style: TextStyle(
                          color: isCompleted ? DesignSystem.onSurfaceVariant : Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          decoration: isCompleted ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      if (plan.description.isNotEmpty)
                        Text(plan.description, style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12)),
                      if (plan.topicName != null)
                        Container(
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(color: DesignSystem.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
                          child: Text(plan.topicName!, style: TextStyle(color: DesignSystem.primary, fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                    ],
                  ),
                ),
                if (!isCompleted && plan.scheduledDate.isBefore(DateTime.now().subtract(const Duration(hours: 1))))
                  const Icon(Icons.error_outline, color: DesignSystem.error, size: 20),
              ],
            ),
          ),
        );
      },
    );
  }
}

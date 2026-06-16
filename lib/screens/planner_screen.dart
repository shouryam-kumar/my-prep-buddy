import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/design_system.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/study_plan.dart';
import 'package:exam_prep_os/models/topic.dart';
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
  bool _isGenerating = false;

  @override
  void initState() {
    super.initState();
    _loadPlans();
  }

  Future<void> _loadPlans() async {
    if (!mounted) return;
    setState(() => _isLoading = true);
    final service = context.read<SupabaseService>();
    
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

  Future<void> _toggleStatus(StudyPlan plan, {bool forceComplete = false}) async {
    final newStatus = forceComplete 
        ? PlanStatus.completed 
        : (plan.status == PlanStatus.completed ? PlanStatus.pending : PlanStatus.completed);
    
    final service = context.read<SupabaseService>();
    await service.updatePlanStatus(plan.id, newStatus);
    _loadPlans();
  }

  Future<void> _deletePlan(StudyPlan plan) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: DesignSystem.surface,
        title: Text('Delete Mission?', style: DesignSystem.interFont.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
        content: Text('Are you sure you want to remove this study objective from your schedule?', style: TextStyle(color: DesignSystem.onSurfaceVariant)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('CANCEL', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: DesignSystem.error),
            child: const Text('DELETE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _isLoading = true);
      final service = context.read<SupabaseService>();
      await service.deleteStudyPlan(plan.id);
      _loadPlans();
    }
  }

  Future<void> _generatePlans({bool isRecoveryMode = false}) async {
    setState(() => _isGenerating = true);
    final service = context.read<SupabaseService>();
    try {
      await service.generateDailyStudyPlans(isRecoveryMode: isRecoveryMode);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to generate study plans: $e'),
            backgroundColor: DesignSystem.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isGenerating = false);
        _loadPlans();
      }
    }
  }

  Future<void> _handleManualResync() async {
    final service = context.read<SupabaseService>();
    setState(() => _isGenerating = true);
    
    final isBurntOut = await service.checkPotentialBurnout();
    
    if (isBurntOut && mounted) {
      setState(() => _isGenerating = false);
      final useRecovery = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: DesignSystem.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.bolt, color: DesignSystem.warning),
              SizedBox(width: 8),
              Text('Recovery Mode?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          content: const Text(
            'It looks like you\'ve missed several tasks recently. Would you like to switch to Recovery Mode? \n\nWe\'ll prioritize shorter, revision-focused tasks to help you catch up without burnout.',
            style: TextStyle(color: DesignSystem.onSurfaceVariant),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('NO, KEEP PLAN', style: TextStyle(color: Colors.white54)),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              style: ElevatedButton.styleFrom(backgroundColor: DesignSystem.warning),
              child: const Text('YES, START RECOVERY', style: TextStyle(color: DesignSystem.background, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      );
      
      if (useRecovery != null) {
        _generatePlans(isRecoveryMode: useRecovery);
      }
    } else {
      _generatePlans(isRecoveryMode: false);
    }
  }

  void _launchTheory(StudyPlan plan) {
    if (plan.topicId == null) return;
    final topic = Topic(
      id: plan.topicId!,
      name: plan.topicName ?? 'Concept Topic',
    );
    context.push('/practice/concepts', extra: topic).then((_) {
      if (mounted) {
        _toggleStatus(plan, forceComplete: true);
      }
    });
  }

  void _launchPractice(StudyPlan plan) {
    if (plan.topicId == null) return;
    final topic = Topic(
      id: plan.topicId!,
      name: plan.topicName ?? 'Practice Topic',
    );
    context.push('/practice/active', extra: topic).then((_) {
      if (mounted) {
        _loadPlans();
      }
    });
  }

  void _showAddTaskSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddTaskSheet(selectedDate: _selectedDate),
    ).then((added) {
      if (added == true && mounted) {
        _loadPlans();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.background,
      appBar: AppBar(
        title: Text('Mission Planner', style: DesignSystem.interFont.copyWith(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.sync_problem, color: DesignSystem.primary),
            tooltip: 'Re-sync & Adapt',
            onPressed: _isLoading || _isGenerating ? null : _handleManualResync,
          ),
          if (_plans != null && _plans!.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.add, color: DesignSystem.primary),
              onPressed: _showAddTaskSheet,
            ),
        ],
      ),

      floatingActionButton: (_plans != null && _plans!.isNotEmpty)
          ? FloatingActionButton(
              backgroundColor: DesignSystem.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              onPressed: _showAddTaskSheet,
              child: const Icon(Icons.add),
            )
          : null,
      body: Column(
        children: [
          _buildCalendarStrip(),
          const SizedBox(height: 10),
          _buildProgressGauge(),
          const SizedBox(height: 10),
          Expanded(
            child: _isLoading || _isGenerating
              ? const Center(child: CircularProgressIndicator(color: DesignSystem.primary))
              : _buildTaskList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarStrip() {
    return Container(
      height: 90,
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 14, 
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
              width: 55,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color: isSelected ? DesignSystem.primary : DesignSystem.surface.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: isSelected ? DesignSystem.primary : Colors.white10),
                boxShadow: isSelected ? [
                  BoxShadow(
                    color: DesignSystem.primary.withValues(alpha: 0.4),
                    blurRadius: 12,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  )
                ] : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('E').format(date).toUpperCase(),
                    style: TextStyle(
                      color: isSelected ? Colors.white : DesignSystem.onSurfaceVariant,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date.day.toString(),
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressGauge() {
    if (_plans == null || _plans!.isEmpty) return const SizedBox.shrink();
    
    final total = _plans!.length;
    final completed = _plans!.where((p) => p.status == PlanStatus.completed).length;
    final percent = total > 0 ? completed / total : 0.0;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DesignSystem.padding),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Daily Objective Progress',
                    style: DesignSystem.interFont.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    percent == 1.0 
                        ? 'All daily slots secured! Excellent performance! 🚀'
                        : '$completed of $total daily study modules completed.',
                    style: const TextStyle(
                      color: DesignSystem.onSurfaceVariant,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 45,
                  height: 45,
                  child: CircularProgressIndicator(
                    value: percent,
                    strokeWidth: 5,
                    backgroundColor: Colors.white10,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      percent == 1.0 ? DesignSystem.accent : DesignSystem.primary,
                    ),
                  ),
                ),
                Text(
                  '${(percent * 100).toInt()}%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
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
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: DesignSystem.primary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: DesignSystem.primary.withValues(alpha: 0.2),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.calendar_month_outlined, color: DesignSystem.primary, size: 48),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Your scheduler is waiting.',
                  textAlign: TextAlign.center,
                  style: DesignSystem.interFont.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Auto-generate an adaptive, high-impact 7-day milestone curriculum personalized directly to your diagnostic baseline.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12, height: 1.4),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: _generatePlans,
                  icon: const Icon(Icons.bolt, color: Colors.white, size: 18),
                  label: const Text(
                    'GENERATE 7-DAY SCHEDULE',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 0.8),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: DesignSystem.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => context.push('/diagnostic-test'),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.white24),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text(
                    'TAKE DIAGNOSTIC ASSESSMENT',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 0.8),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: _showAddTaskSheet,
                  icon: const Icon(Icons.add, color: DesignSystem.accent, size: 18),
                  label: const Text(
                    'Create Custom Study Mission',
                    style: TextStyle(color: DesignSystem.accent, fontWeight: FontWeight.bold),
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
        final isTheory = plan.title.toLowerCase().contains('theory');

        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 300 + (index * 50).clamp(0, 400)),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, 20 * (1 - value)),
              child: Opacity(
                opacity: value,
                child: child,
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: GlassCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: Icon(
                        isCompleted ? Icons.check_circle : Icons.circle_outlined,
                        color: isCompleted ? DesignSystem.accent : DesignSystem.onSurfaceVariant,
                      ),
                      onPressed: () => _toggleStatus(plan),
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            plan.title,
                            style: TextStyle(
                              color: isCompleted ? DesignSystem.onSurfaceVariant : Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              decoration: isCompleted ? TextDecoration.lineThrough : null,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            plan.description,
                            style: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 12, height: 1.3),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Action controls (delete/alert)
                    Column(
                      children: [
                        IconButton(
                          icon: Icon(Icons.delete_outline, color: DesignSystem.error.withValues(alpha: 0.6), size: 18),
                          onPressed: () => _deletePlan(plan),
                          constraints: const BoxConstraints(),
                          padding: EdgeInsets.zero,
                        ),
                        if (!isCompleted && plan.scheduledDate.isBefore(DateTime.now().subtract(const Duration(hours: 12))))
                          const Padding(
                            padding: EdgeInsets.only(top: 8.0),
                            child: Icon(Icons.error_outline, color: DesignSystem.error, size: 16),
                          ),
                      ],
                    )
                  ],
                ),
                // Footer section with badges and launch actions
                if (plan.topicName != null || !isCompleted) ...[
                  const SizedBox(height: 12),
                  const Divider(color: Colors.white10, height: 1),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Badge
                      if (plan.topicName != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: DesignSystem.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: DesignSystem.primary.withValues(alpha: 0.2)),
                          ),
                          child: Text(
                            plan.topicName!,
                            style: const TextStyle(color: DesignSystem.primary, fontSize: 9, fontWeight: FontWeight.bold),
                          ),
                        )
                      else
                        const SizedBox.shrink(),
                      
                      // Launch button
                      if (!isCompleted && plan.topicId != null)
                        ElevatedButton.icon(
                          onPressed: isTheory ? () => _launchTheory(plan) : () => _launchPractice(plan),
                          icon: Icon(
                            isTheory ? Icons.chrome_reader_mode_outlined : Icons.bolt,
                            size: 13,
                            color: Colors.white,
                          ),
                          label: Text(
                            isTheory ? 'STUDY THEORY' : 'PRACTICE DRILL',
                            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isTheory ? DesignSystem.primary : DesignSystem.accent,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            minimumSize: Size.zero,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    },
    );
  }
}

class AddTaskSheet extends StatefulWidget {
  final DateTime selectedDate;
  const AddTaskSheet({super.key, required this.selectedDate});

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _durationController = TextEditingController(text: '30');

  String? _selectedSubject;
  Topic? _selectedTopic;
  late DateTime _scheduledDate;
  int _executionOrder = 1; // 1 = Theory, 2 = Practice

  List<Topic> _allTopics = [];
  List<Topic> _filteredTopics = [];
  bool _isLoadingTopics = true;

  final List<String> _subjects = [
    'GA & GS',
    'Quantitative Mathematics',
    'Logical Reasoning',
    'English Language'
  ];

  @override
  void initState() {
    super.initState();
    _scheduledDate = widget.selectedDate;
    _loadTopics();
  }

  Future<void> _loadTopics() async {
    final service = context.read<SupabaseService>();
    final topics = await service.getLeafTopics();
    if (mounted) {
      setState(() {
        _allTopics = topics;
        _isLoadingTopics = false;
      });
    }
  }

  void _filterTopics(String? subject) {
    if (subject == null) {
      _filteredTopics = [];
    } else {
      _filteredTopics = _allTopics.where((t) => t.subject == subject).toList();
    }
    _selectedTopic = null;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  Future<void> _saveTask() async {
    if (!_formKey.currentState!.validate() || _selectedTopic == null) {
      if (_selectedTopic == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a valid study topic.'), backgroundColor: DesignSystem.error),
        );
      }
      return;
    }

    final service = context.read<SupabaseService>();
    try {
      await service.createStudyPlan(
        topicId: _selectedTopic!.id,
        date: _scheduledDate,
        title: _titleController.text.trim(),
        description: _descController.text.trim(),
        estimatedTime: int.tryParse(_durationController.text) ?? 30,
        executionOrder: _executionOrder,
      );
      if (mounted) {
        Navigator.pop(context, true);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Objective added to your mission map.'), backgroundColor: DesignSystem.accent),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save study plan: $e'), backgroundColor: DesignSystem.error),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    
    return Container(
      padding: EdgeInsets.fromLTRB(16, 24, 16, 16 + bottomInset),
      decoration: BoxDecoration(
        color: DesignSystem.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border.all(color: Colors.white10, width: 1),
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Schedule Custom Mission',
                    style: DesignSystem.interFont.copyWith(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white30),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Title Field
              TextFormField(
                controller: _titleController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Mission Title',
                  labelStyle: const TextStyle(color: DesignSystem.onSurfaceVariant),
                  enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.white10), borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: DesignSystem.primary), borderRadius: BorderRadius.circular(12)),
                  errorBorder: OutlineInputBorder(borderSide: const BorderSide(color: DesignSystem.error), borderRadius: BorderRadius.circular(12)),
                  focusedErrorBorder: OutlineInputBorder(borderSide: const BorderSide(color: DesignSystem.error), borderRadius: BorderRadius.circular(12)),
                ),
                validator: (val) => val == null || val.trim().isEmpty ? 'Please enter a title' : null,
              ),
              const SizedBox(height: 16),

              // Description Field
              TextFormField(
                controller: _descController,
                maxLines: 2,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Mission Description',
                  labelStyle: const TextStyle(color: DesignSystem.onSurfaceVariant),
                  enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.white10), borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: DesignSystem.primary), borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 16),

              // Subject Dropdown
              DropdownButtonFormField<String>(
                initialValue: _selectedSubject,
                dropdownColor: DesignSystem.surface,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Subject',
                  labelStyle: const TextStyle(color: DesignSystem.onSurfaceVariant),
                  enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.white10), borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: DesignSystem.primary), borderRadius: BorderRadius.circular(12)),
                ),
                items: _subjects.map((sub) => DropdownMenuItem(value: sub, child: Text(sub))).toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedSubject = val;
                    _filterTopics(val);
                  });
                },
              ),
              const SizedBox(height: 16),

              // Topic Dropdown (dynamic)
              _isLoadingTopics
                  ? const Center(child: Padding(padding: EdgeInsets.all(8.0), child: CircularProgressIndicator(color: DesignSystem.primary)))
                  : DropdownButtonFormField<Topic>(
                      initialValue: _selectedTopic,
                      dropdownColor: DesignSystem.surface,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: 'Topic Milestone',
                        labelStyle: const TextStyle(color: DesignSystem.onSurfaceVariant),
                        enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.white10), borderRadius: BorderRadius.circular(12)),
                        focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: DesignSystem.primary), borderRadius: BorderRadius.circular(12)),
                      ),
                      items: _filteredTopics.map((topic) => DropdownMenuItem(value: topic, child: Text(topic.name, overflow: TextOverflow.ellipsis))).toList(),
                      onChanged: _selectedSubject == null 
                          ? null 
                          : (val) => setState(() => _selectedTopic = val),
                    ),
              const SizedBox(height: 16),

              // Date Selector
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Scheduled Date: ${DateFormat('yyyy-MM-dd').format(_scheduledDate)}',
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _scheduledDate,
                        firstDate: DateTime.now().subtract(const Duration(days: 7)),
                        lastDate: DateTime.now().add(const Duration(days: 30)),
                        builder: (context, child) => Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: const ColorScheme.dark(
                              primary: DesignSystem.primary,
                              onPrimary: Colors.white,
                              surface: DesignSystem.surface,
                              onSurface: Colors.white,
                            ),
                          ),
                          child: child!,
                        ),
                      );
                      if (picked != null) {
                        setState(() => _scheduledDate = picked);
                      }
                    },
                    icon: const Icon(Icons.calendar_today, size: 14, color: DesignSystem.primary),
                    label: const Text('CHANGE', style: TextStyle(color: DesignSystem.primary, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Sub-settings: Execution order (Theory vs Practice) & duration
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      initialValue: _executionOrder,
                      dropdownColor: DesignSystem.surface,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: 'Session Type',
                        labelStyle: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 11),
                        enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.white10), borderRadius: BorderRadius.circular(12)),
                      ),
                      items: const [
                        DropdownMenuItem(value: 1, child: Text('Theory Study')),
                        DropdownMenuItem(value: 2, child: Text('Practice Drill')),
                      ],
                      onChanged: (val) => setState(() => _executionOrder = val ?? 1),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _durationController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: 'Est. Minutes',
                        labelStyle: const TextStyle(color: DesignSystem.onSurfaceVariant, fontSize: 11),
                        enabledBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.white10), borderRadius: BorderRadius.circular(12)),
                      ),
                      validator: (val) => val == null || int.tryParse(val) == null ? 'Enter valid number' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Submit Button
              ElevatedButton(
                onPressed: _saveTask,
                style: ElevatedButton.styleFrom(
                  backgroundColor: DesignSystem.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  'CONFIRM & SCHEDULE',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 0.8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

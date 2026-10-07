import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/supabase_service.dart';
import 'package:exam_prep_os/models/study_plan.dart';
import 'package:exam_prep_os/models/topic.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:exam_prep_os/widgets/content_cards.dart';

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
    final c = context.prep;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: c.surface,
        title: Text(
          'Delete Mission?',
          style: TextStyle(color: c.ink, fontWeight: FontWeight.bold),
        ),
        content: Text(
          'Are you sure you want to remove this study objective from your schedule?',
          style: TextStyle(color: c.ink2),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('CANCEL', style: TextStyle(color: c.ink2, fontWeight: FontWeight.w600)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: c.warn),
            child: const Text(
              'DELETE',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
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
    final c = context.prep;
    setState(() => _isGenerating = true);
    final service = context.read<SupabaseService>();
    try {
      await service.generateDailyStudyPlans(isRecoveryMode: isRecoveryMode);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to generate study plans: $e'),
            backgroundColor: c.warn,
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
    final c = context.prep;
    
    if (isBurntOut && mounted) {
      setState(() => _isGenerating = false);
      final useRecovery = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: c.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.card)),
          title: Row(
            children: [
              Icon(Icons.bolt, color: c.warn),
              const SizedBox(width: 8),
              Text(
                'Recovery Mode?',
                style: TextStyle(color: c.ink, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          content: Text(
            'It looks like you\'ve missed several tasks recently. Would you like to switch to Recovery Mode? \n\nWe\'ll prioritize shorter, revision-focused tasks to help you catch up without burnout.',
            style: TextStyle(color: c.ink2),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text('NO, KEEP PLAN', style: TextStyle(color: c.ink2, fontWeight: FontWeight.w600)),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              style: ElevatedButton.styleFrom(backgroundColor: c.warn),
              child: Text(
                'YES, START RECOVERY',
                style: TextStyle(color: c.surface, fontWeight: FontWeight.bold),
              ),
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
    final c = context.prep;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        title: Text(
          'Mission Planner',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: c.ink,
            fontSize: 22,
            letterSpacing: -0.5,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.sync_problem, color: c.accent),
            tooltip: 'Re-sync & Adapt',
            onPressed: _isLoading || _isGenerating ? null : _handleManualResync,
          ),
          if (_plans != null && _plans!.isNotEmpty)
            IconButton(
              icon: Icon(Icons.add, color: c.accent),
              onPressed: _showAddTaskSheet,
            ),
        ],
      ),

      floatingActionButton: (_plans != null && _plans!.isNotEmpty)
          ? FloatingActionButton(
              backgroundColor: c.accent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              onPressed: _showAddTaskSheet,
              child: const Icon(Icons.add),
            )
          : null,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            children: [
              _buildCalendarStrip(),
              const SizedBox(height: 10),
              _buildProgressGauge(),
              const SizedBox(height: 10),
              Expanded(
                child: _isLoading || _isGenerating
                  ? Center(child: CircularProgressIndicator(color: c.accent))
                  : _buildTaskList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarStrip() {
    final c = context.prep;
    return Container(
      height: 94,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 14, 
        padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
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
              width: 58,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color: isSelected ? c.accent : c.surface,
                borderRadius: BorderRadius.circular(R.sm),
                border: Border.all(color: isSelected ? c.accent : c.line, width: 1),
                boxShadow: isSelected ? [
                  BoxShadow(
                    color: c.accent.withOpacity(0.3),
                    blurRadius: 12,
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
                      color: isSelected ? Colors.white : c.ink3,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    date.day.toString(),
                    style: TextStyle(
                      color: isSelected ? Colors.white : c.ink,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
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
    
    final totalMins = _plans!.fold<int>(0, (sum, p) => sum + p.estimatedTimeMinutes);
    final completedMins = _plans!
        .where((p) => p.status == PlanStatus.completed)
        .fold<int>(0, (sum, p) => sum + p.estimatedTimeMinutes);
    
    final c = context.prep;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Gap.pad),
      child: Column(
        children: [
          GlassCard(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Daily Objective Progress',
                        style: TextStyle(
                          color: c.ink,
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        percent == 1.0 
                            ? 'All daily study missions secured! 🚀'
                            : '$completed of $total modules | $completedMins / $totalMins mins',
                        style: TextStyle(
                          color: c.ink2,
                          fontSize: 12,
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
                      width: 48,
                      height: 48,
                      child: CircularProgressIndicator(
                        value: percent,
                        strokeWidth: 5,
                        backgroundColor: c.line,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          percent == 1.0 ? c.good : c.accent,
                        ),
                      ),
                    ),
                    Text(
                      '${(percent * 100).toInt()}%',
                      style: TextStyle(
                        color: c.ink,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskList() {
    final c = context.prep;
    if (_plans == null || _plans!.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Gap.pad),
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
                      color: c.accentWeak,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.calendar_month_outlined, color: c.accent, size: 48),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Your scheduler is waiting.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: c.ink,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Auto-generate an adaptive, high-impact 7-day milestone curriculum personalized directly to your diagnostic baseline.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: c.ink2,
                    fontSize: 13,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: () => _generatePlans(),
                  icon: const Icon(Icons.bolt, color: Colors.white, size: 18),
                  label: const Text('GENERATE 7-DAY SCHEDULE'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => context.push('/diagnostic-test'),
                  child: const Text('TAKE DIAGNOSTIC ASSESSMENT'),
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: _showAddTaskSheet,
                  icon: Icon(Icons.add, color: c.accent, size: 18),
                  label: Text(
                    'Create Custom Study Mission',
                    style: TextStyle(color: c.accent, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: Gap.pad, vertical: 8),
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
                          color: isCompleted ? c.good : c.ink3,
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
                                color: isCompleted ? c.ink3 : c.ink,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                decoration: isCompleted ? TextDecoration.lineThrough : null,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              plan.description,
                              style: TextStyle(color: c.ink2, fontSize: 13, height: 1.35),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: isTheory ? c.accentWeak : c.goodWeak,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        isTheory ? Icons.menu_book_rounded : Icons.fitness_center_rounded,
                                        size: 11,
                                        color: isTheory ? c.accent : c.good,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        isTheory ? 'Theory' : 'Practice',
                                        style: TextStyle(
                                          color: isTheory ? c.accent : c.good,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Icon(Icons.timer_outlined, color: c.ink3, size: 12),
                                const SizedBox(width: 4),
                                Text(
                                  '${plan.estimatedTimeMinutes} mins',
                                  style: TextStyle(color: c.ink3, fontSize: 11, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Action controls (delete/alert)
                      Column(
                        children: [
                          IconButton(
                            icon: Icon(Icons.delete_outline, color: c.warn.withOpacity(0.7), size: 18),
                            onPressed: () => _deletePlan(plan),
                            constraints: const BoxConstraints(),
                            padding: EdgeInsets.zero,
                          ),
                          if (!isCompleted && plan.scheduledDate.isBefore(DateTime.now().subtract(const Duration(hours: 12))))
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Icon(Icons.error_outline, color: c.warn, size: 16),
                            ),
                        ],
                      )
                    ],
                  ),
                  // Footer section with badges and launch actions
                  if (plan.topicName != null || !isCompleted) ...[
                    const SizedBox(height: 12),
                    Divider(color: c.line, height: 1),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Badge
                        if (plan.topicName != null)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: c.accentWeak,
                              borderRadius: BorderRadius.circular(R.sm),
                              border: Border.all(color: c.accent.withOpacity(0.2)),
                            ),
                            child: Text(
                              plan.topicName!,
                              style: TextStyle(
                                color: c.accent,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          )
                        else
                          const SizedBox.shrink(),
                        
                        // Launch button
                        if (!isCompleted && plan.topicId != null)
                          SizedBox(
                            height: 36,
                            child: FilledButton.icon(
                              onPressed: isTheory ? () => _launchTheory(plan) : () => _launchPractice(plan),
                              icon: Icon(
                                isTheory ? Icons.chrome_reader_mode_outlined : Icons.bolt,
                                size: 14,
                                color: Colors.white,
                              ),
                              label: Text(
                                isTheory ? 'STUDY THEORY' : 'PRACTICE DRILL',
                                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.white),
                              ),
                              style: FilledButton.styleFrom(
                                backgroundColor: isTheory ? c.accent : c.good,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                minimumSize: const Size(0, 36),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.sm)),
                              ),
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
    final c = context.prep;
    if (!_formKey.currentState!.validate() || _selectedTopic == null) {
      if (_selectedTopic == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: const Text('Please select a valid study topic.'), backgroundColor: c.warn),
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
          SnackBar(content: const Text('Objective added to your mission map.'), backgroundColor: c.good),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save study plan: $e'), backgroundColor: c.warn),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.prep;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    
    return Container(
      padding: EdgeInsets.fromLTRB(16, 24, 16, 16 + bottomInset),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(R.card)),
        border: Border.all(color: c.line, width: 1),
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
                    style: TextStyle(
                      color: c.ink,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close, color: c.ink3),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Title Field
              TextFormField(
                controller: _titleController,
                style: TextStyle(color: c.ink),
                decoration: InputDecoration(
                  labelText: 'Mission Title',
                  labelStyle: TextStyle(color: c.ink2),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: c.line), borderRadius: BorderRadius.circular(R.sm)),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: c.accent), borderRadius: BorderRadius.circular(R.sm)),
                  errorBorder: OutlineInputBorder(borderSide: BorderSide(color: c.warn), borderRadius: BorderRadius.circular(R.sm)),
                  focusedErrorBorder: OutlineInputBorder(borderSide: BorderSide(color: c.warn), borderRadius: BorderRadius.circular(R.sm)),
                ),
                validator: (val) => val == null || val.trim().isEmpty ? 'Please enter a title' : null,
              ),
              const SizedBox(height: 16),

              // Description Field
              TextFormField(
                controller: _descController,
                maxLines: 2,
                style: TextStyle(color: c.ink),
                decoration: InputDecoration(
                  labelText: 'Mission Description',
                  labelStyle: TextStyle(color: c.ink2),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: c.line), borderRadius: BorderRadius.circular(R.sm)),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: c.accent), borderRadius: BorderRadius.circular(R.sm)),
                ),
              ),
              const SizedBox(height: 16),

              // Subject Dropdown
              DropdownButtonFormField<String>(
                initialValue: _selectedSubject,
                dropdownColor: c.surface,
                style: TextStyle(color: c.ink),
                decoration: InputDecoration(
                  labelText: 'Subject',
                  labelStyle: TextStyle(color: c.ink2),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: c.line), borderRadius: BorderRadius.circular(R.sm)),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: c.accent), borderRadius: BorderRadius.circular(R.sm)),
                ),
                items: _subjects.map((sub) => DropdownMenuItem(value: sub, child: Text(sub, style: TextStyle(color: c.ink)))).toList(),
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
                  ? Center(child: Padding(padding: const EdgeInsets.all(8.0), child: CircularProgressIndicator(color: c.accent)))
                  : DropdownButtonFormField<Topic>(
                      initialValue: _selectedTopic,
                      dropdownColor: c.surface,
                      style: TextStyle(color: c.ink),
                      decoration: InputDecoration(
                        labelText: 'Topic Milestone',
                        labelStyle: TextStyle(color: c.ink2),
                        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: c.line), borderRadius: BorderRadius.circular(R.sm)),
                        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: c.accent), borderRadius: BorderRadius.circular(R.sm)),
                      ),
                      items: _filteredTopics.map((topic) => DropdownMenuItem(value: topic, child: Text(topic.name, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.ink)))).toList(),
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
                      style: TextStyle(color: c.ink, fontSize: 13),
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
                            colorScheme: ColorScheme.dark(
                              primary: c.accent,
                              onPrimary: Colors.white,
                              surface: c.surface,
                              onSurface: c.ink,
                            ),
                          ),
                          child: child!,
                        ),
                      );
                      if (picked != null) {
                        setState(() => _scheduledDate = picked);
                      }
                    },
                    icon: Icon(Icons.calendar_today, size: 14, color: c.accent),
                    label: Text('CHANGE', style: TextStyle(color: c.accent, fontSize: 12, fontWeight: FontWeight.bold)),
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
                      dropdownColor: c.surface,
                      style: TextStyle(color: c.ink),
                      decoration: InputDecoration(
                        labelText: 'Session Type',
                        labelStyle: TextStyle(color: c.ink2, fontSize: 11),
                        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: c.line), borderRadius: BorderRadius.circular(R.sm)),
                      ),
                      items: [
                        DropdownMenuItem(value: 1, child: Text('Theory Study', style: TextStyle(color: c.ink))),
                        DropdownMenuItem(value: 2, child: Text('Practice Drill', style: TextStyle(color: c.ink))),
                      ],
                      onChanged: (val) => setState(() => _executionOrder = val ?? 1),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _durationController,
                      keyboardType: TextInputType.number,
                      style: TextStyle(color: c.ink),
                      decoration: InputDecoration(
                        labelText: 'Est. Minutes',
                        labelStyle: TextStyle(color: c.ink2, fontSize: 11),
                        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: c.line), borderRadius: BorderRadius.circular(R.sm)),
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
                  backgroundColor: c.accent,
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

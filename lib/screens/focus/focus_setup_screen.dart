import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:exam_prep_os/theme/app_theme.dart';
import 'package:exam_prep_os/services/focus_service.dart';
import 'package:flutter/foundation.dart';
import 'package:exam_prep_os/models/focus_preferences.dart';
import 'focus_block_apps_sheet.dart';
import 'package:exam_prep_os/widgets/medha/medha.dart';

class FocusSetupScreen extends StatefulWidget {
  const FocusSetupScreen({super.key});

  @override
  State<FocusSetupScreen> createState() => _FocusSetupScreenState();
}

class _FocusSetupScreenState extends State<FocusSetupScreen> {
  final List<int> _presetDurations = [15, 25, 45, 60];
  int _selectedDuration = 25;
  String _selectedSoundId = FocusSounds.all.first.id;
  Map<String, dynamic>? _adaptiveSuggestion;
  Map<String, dynamic>? _todayStats;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final focusService = context.read<FocusService>();
    final suggestion = await focusService.getAdaptiveSuggestion();
    final stats = await focusService.getTodayStats();
    
    final prefs = focusService.preferences;
    
    if (mounted) {
      setState(() {
        _adaptiveSuggestion = suggestion;
        _todayStats = stats;
        _selectedDuration = prefs.preferredDurationMinutes;
        _selectedSoundId = prefs.preferredSound;
        _isLoading = false;
      });
    }
  }

  Future<void> _startFocusSession() async {
    final focusService = context.read<FocusService>();
    
    // Start session globally
    await focusService.startSession(
      durationMinutes: _selectedDuration,
      sound: _selectedSoundId,
    );

    if (mounted) {
      // Drop user directly at the dashboard with the mini-bar running
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) => MedhaBusy(
        busy: _isLoading,
        loader: Scaffold(backgroundColor: context.prep.bg, body: const MedhaLoader()),
        builder: _loaded,
      );

  Widget _loaded(BuildContext context) {

    return Scaffold(
      backgroundColor: context.prep.bg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: _buildHeader(context),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: Gap.pad, vertical: Gap.gap),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  if (_adaptiveSuggestion != null) _buildAdaptiveSuggestion(),
                  if (_adaptiveSuggestion != null) SizedBox(height: Gap.gap),
                  _buildDurationSelector(),
                  SizedBox(height: Gap.gap * 1.5),
                  _buildSoundSelector(),
                  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) ...[
                    SizedBox(height: Gap.gap * 1.5),
                    _buildAdvancedOptions(),
                  ],
                  SizedBox(height: Gap.gap * 2),
                  if (_todayStats != null) _buildTodayStats(),
                  SizedBox(height: Gap.gap * 2),
                  _buildStartButton(),
                  SizedBox(height: Gap.pad),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Gap.pad),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            context.prep.accent.withOpacity(0.15),
            context.prep.bg,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.arrow_back, color: context.prep.ink),
                onPressed: () => context.pop(),
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
              ),
            ],
          ),
          SizedBox(height: Gap.gap),
          Text(
            'Focus Session',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: context.prep.ink,
              letterSpacing: -0.5,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Set your mind up for success',
            style: TextStyle(
              fontSize: 16,
              color: context.prep.ink2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdaptiveSuggestion() {
    return Container(
      padding: EdgeInsets.all(Gap.gap),
      decoration: prepCard(context).copyWith(
        border: Border.all(color: context.prep.accent.withOpacity(0.3)),
        color: context.prep.surface.withOpacity(0.8),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: context.prep.accent.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.auto_awesome, color: context.prep.accent, size: 24),
          ),
          SizedBox(width: Gap.gap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Suggestion',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: context.prep.accent,
                    letterSpacing: 0.5,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Your best focus window is now. Try ${_adaptiveSuggestion!['suggestedDuration']} minutes for ${_adaptiveSuggestion!['session_type'] ?? 'Deep Work'}.',
                  style: TextStyle(
                    fontSize: 14,
                    color: context.prep.ink,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDurationSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Duration (minutes)',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: context.prep.ink,
          ),
        ),
        SizedBox(height: Gap.gap),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ..._presetDurations.map((duration) => Padding(
                padding: EdgeInsets.only(right: 12),
                child: ChoiceChip(
                  label: Text('$duration'),
                  labelStyle: TextStyle(
                    color: _selectedDuration == duration ? context.prep.onAccent : context.prep.ink,
                    fontWeight: _selectedDuration == duration ? FontWeight.w600 : FontWeight.normal,
                  ),
                  selected: _selectedDuration == duration,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() => _selectedDuration = duration);
                    }
                  },
                  backgroundColor: context.prep.surface,
                  selectedColor: context.prep.accent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(R.pill),
                  ),
                  side: BorderSide(
                    color: _selectedDuration == duration ? context.prep.accent : context.prep.line,
                  ),
                ),
              )),
              ActionChip(
                label: Text('Custom'),
                labelStyle: TextStyle(color: context.prep.ink),
                backgroundColor: context.prep.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(R.pill),
                ),
                side: BorderSide(color: context.prep.line),
                onPressed: _showCustomDurationDialog,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _showCustomDurationDialog() async {
    int tempDuration = _selectedDuration;
    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: context.prep.surface,
              title: Text('Custom Duration', style: TextStyle(color: context.prep.ink)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$tempDuration minutes',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: context.prep.accent,
                    ),
                  ),
                  Slider(
                    value: tempDuration.toDouble(),
                    min: 5,
                    max: 120,
                    divisions: 23,
                    activeColor: context.prep.accent,
                    inactiveColor: context.prep.line,
                    onChanged: (value) {
                      setDialogState(() {
                        tempDuration = value.toInt();
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Cancel', style: TextStyle(color: context.prep.ink2)),
                ),
                TextButton(
                  onPressed: () {
                    setState(() => _selectedDuration = tempDuration);
                    Navigator.pop(context);
                  },
                  child: Text('Apply', style: TextStyle(color: context.prep.accent)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildSoundSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Background Sound',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: context.prep.ink,
          ),
        ),
        SizedBox(height: Gap.gap),
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: Gap.gap,
            mainAxisSpacing: Gap.gap,
            childAspectRatio: 2.5,
          ),
          itemCount: FocusSounds.all.length,
          itemBuilder: (context, index) {
            final sound = FocusSounds.all[index];
            final isSelected = _selectedSoundId == sound.id;
            
            return GestureDetector(
              onTap: () {
                setState(() => _selectedSoundId = sound.id);
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: isSelected ? context.prep.accent.withOpacity(0.05) : context.prep.surface,
                  borderRadius: BorderRadius.circular(R.sm),
                  border: Border.all(
                    color: isSelected ? context.prep.accent : context.prep.line,
                    width: isSelected ? 2 : 1,
                  ),
                  boxShadow: isSelected ? [
                    BoxShadow(
                      color: context.prep.accent.withOpacity(0.1),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    )
                  ] : [],
                ),
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Text(
                      sound.icon,
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        sound.label,
                        style: TextStyle(
                          color: isSelected ? context.prep.accent : context.prep.ink,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildAdvancedOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Advanced Options',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: context.prep.ink,
          ),
        ),
        SizedBox(height: Gap.gap),
        Container(
          padding: EdgeInsets.all(Gap.gap),
          decoration: prepCard(context),
          child: Column(
            children: [
              _buildStrictFocusToggle(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStrictFocusToggle() {
    final focusService = context.watch<FocusService>();
    final prefs = focusService.preferences;
    final platform = const MethodChannel('exam_prep_os/focus_channel');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Strict Mode (Android Only)',
                    style: TextStyle(fontWeight: FontWeight.w600, color: context.prep.ink),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Block distracting apps during sessions',
                    style: TextStyle(fontSize: 13, color: context.prep.ink2),
                  ),
                ],
              ),
            ),
            Switch(
              value: prefs.strictMode,
              activeColor: context.prep.accent,
              onChanged: (val) async {
                if (val) {
                  // Check permission
                  try {
                    final hasPermission = await platform.invokeMethod<bool>('checkAccessibilityPermission') ?? false;
                    if (!hasPermission) {
                      _showAccessibilityDialog(platform);
                      return;
                    }
                  } on PlatformException catch (e) {
                    debugPrint("Failed to check permission: '${e.message}'.");
                  }
                }
                focusService.updatePreferences(prefs.copyWith(strictMode: val));
              },
            ),
          ],
        ),
        if (prefs.strictMode) ...[
          SizedBox(height: Gap.gap),
          Divider(color: context.prep.line),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.app_blocking, color: context.prep.ink2),
            title: Text('Configure Blocked Apps', style: TextStyle(color: context.prep.ink)),
            trailing: Icon(Icons.chevron_right, color: context.prep.ink2),
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => FocusBlockAppsSheet(
                  preferences: prefs,
                  onSave: (blockedApps) {
                    focusService.updatePreferences(prefs.copyWith(blockedApps: blockedApps));
                  },
                ),
              );
            },
          )
        ],
      ],
    );
  }

  void _showAccessibilityDialog(MethodChannel platform) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Permission Required'),
        content: Text('Strict Mode requires Accessibility permissions to block apps from launching. Please enable it for Medha Focus Assistant in your device settings.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              platform.invokeMethod('openAccessibilitySettings');
            },
            child: Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  Widget _buildTodayStats() {
    return Container(
      padding: EdgeInsets.all(Gap.gap),
      decoration: prepCard(context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Sessions', '${_todayStats!['sessionsCompleted'] ?? 0}'),
          Container(height: 40, width: 1, color: context.prep.line),
          _buildStatItem('Focus Time', '${_todayStats!['totalMinutes'] ?? 0} min'),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: context.prep.ink,
          ),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: context.prep.ink2,
          ),
        ),
      ],
    );
  }

  Widget _buildStartButton() {
    return FilledButton(
      onPressed: _startFocusSession,
      style: FilledButton.styleFrom(
        backgroundColor: context.prep.accent,
        foregroundColor: context.prep.onAccent,
        padding: EdgeInsets.symmetric(vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(R.btn),
        ),
        elevation: 0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Start Focus Session',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(width: 8),
          Icon(Icons.arrow_forward_rounded, size: 20),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:installed_apps/installed_apps.dart';
import 'package:installed_apps/app_info.dart';
import '../../../theme/app_theme.dart';
import '../../../models/focus_preferences.dart';

class FocusBlockAppsSheet extends StatefulWidget {
  final FocusPreferences preferences;
  final Function(List<String>) onSave;

  const FocusBlockAppsSheet({
    super.key,
    required this.preferences,
    required this.onSave,
  });

  @override
  State<FocusBlockAppsSheet> createState() => _FocusBlockAppsSheetState();
}

class _FocusBlockAppsSheetState extends State<FocusBlockAppsSheet> {
  List<AppInfo> _installedApps = [];
  Set<String> _blockedPackages = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _blockedPackages = Set.from(widget.preferences.blockedApps);
    _loadApps();
  }

  Future<void> _loadApps() async {
    try {
      final apps = await InstalledApps.getInstalledApps(excludeSystemApps: true, withIcon: true);
      setState(() {
        _installedApps = apps.where((app) => app.packageName != 'com.exam_prep.my_prep_buddy').toList();
        _installedApps.sort((a, b) => (a.name ?? '').compareTo(b.name ?? ''));
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Error loading apps: $e');
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.prep.bg,
        borderRadius: BorderRadius.vertical(top: Radius.circular(R.card)),
      ),
      padding: EdgeInsets.only(
        top: Gap.gap,
        left: Gap.pad,
        right: Gap.pad,
        bottom: MediaQuery.of(context).padding.bottom + Gap.gap,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: context.prep.line,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(height: Gap.gap),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Blocked Apps',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.prep.ink,
                ),
              ),
              TextButton(
                onPressed: () {
                  widget.onSave(_blockedPackages.toList());
                  Navigator.pop(context);
                },
                child: Text('Save', style: TextStyle(color: context.prep.accent, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          Text(
            'Select the apps you want to block during Strict Focus Mode.',
            style: TextStyle(color: context.prep.ink2),
          ),
          SizedBox(height: Gap.gap),
          if (_isLoading)
            Expanded(child: Center(child: CircularProgressIndicator(color: context.prep.accent)))
          else
            Expanded(
              child: ListView.builder(
                itemCount: _installedApps.length,
                itemBuilder: (context, index) {
                  final app = _installedApps[index];
                  final isBlocked = _blockedPackages.contains(app.packageName);
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: app.icon != null
                        ? Image.memory(app.icon!, width: 40, height: 40)
                        : Icon(Icons.android, color: context.prep.ink2),
                    title: Text(app.name ?? app.packageName ?? 'Unknown', style: TextStyle(color: context.prep.ink)),
                    trailing: Checkbox(
                      value: isBlocked,
                      activeColor: context.prep.accent,
                      onChanged: (val) {
                        setState(() {
                          if (val == true) {
                            _blockedPackages.add(app.packageName!);
                          } else {
                            _blockedPackages.remove(app.packageName!);
                          }
                        });
                      },
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

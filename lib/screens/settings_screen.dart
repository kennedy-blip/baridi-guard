part of '../main.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({
    super.key,
    required this.theme,
    required this.role,
    required this.onTheme,
    required this.onRole,
  });

  final GuardTheme theme;
  final String role;
  final ValueChanged<GuardTheme> onTheme;
  final ValueChanged<String> onRole;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<int>(
      future: LocalStore.storageChars(),
      builder: (context, snapshot) {
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            pageTitle('Settings & APK center', 'Workspace preferences and build information'),
            const SizedBox(height: 14),
            panel(
              context,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('USER ROLE', style: TextStyle(fontWeight: FontWeight.bold)),
                  DropdownButtonFormField<String>(
                    initialValue: role,
                    items: const [
                      DropdownMenuItem(value: 'Cold-Chain Officer', child: Text('Cold-Chain Officer / Facility Lead')),
                      DropdownMenuItem(value: 'Attendant', child: Text('Ward / Cold-Room Attendant')),
                    ],
                    onChanged: (value) {
                      if (value != null) onRole(value);
                    },
                  ),
                  const Text(
                    'Role selection is a local UI preference, not secure authentication or server-enforced authorization.',
                    style: TextStyle(fontSize: 12, color: Colors.orange),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            panel(
              context,
              Column(
                children: [
                  const Text('THEME', style: TextStyle(fontWeight: FontWeight.bold)),
                  DropdownButtonFormField<GuardTheme>(
                    initialValue: theme,
                    items: const [
                      DropdownMenuItem(value: GuardTheme.cryo, child: Text('Cryo Obsidian')),
                      DropdownMenuItem(value: GuardTheme.daylight, child: Text('Daylight Clinic')),
                      DropdownMenuItem(value: GuardTheme.blackout, child: Text('High-Contrast Blackout')),
                    ],
                    onChanged: (value) {
                      if (value != null) onTheme(value);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            panel(context, Text('Local storage estimate: ${snapshot.data ?? 0} characters. Data remains on this device/browser profile and is not synced.')),
            const SizedBox(height: 12),
            panel(
              context,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('ANDROID APK', style: TextStyle(fontWeight: FontWeight.bold)),
                  const Text('Build: flutter build apk --release'),
                  const Text('Artifact: build/app/outputs/flutter-apk/app-release.apk'),
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    onPressed: () async {
                      final uri = Uri.parse('https://github.com/kennedy-blip/baridi-guard/releases/latest');
                      await launchUrl(uri, mode: LaunchMode.externalApplication);
                    },
                    icon: const Icon(Icons.download),
                    label: const Text('Download Android APK'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Thermal estimates are planning aids only. Follow product-specific guidance and local cold-chain procedures.',
              style: TextStyle(color: Colors.orange, fontSize: 12),
            ),
          ],
        );
      },
    );
  }
}

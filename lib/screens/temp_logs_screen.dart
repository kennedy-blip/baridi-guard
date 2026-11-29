part of '../main.dart';

class LogsPage extends StatefulWidget {
  const LogsPage({super.key});

  @override
  State<LogsPage> createState() => _LogsPageState();
}

class _LogsPageState extends State<LogsPage> {
  List<TemperatureRecord> rows = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final result = await LocalStore.logs();
    if (mounted) setState(() => rows = result);
  }

  Future<void> _add() async {
    final temperature = TextEditingController(text: '4.0');
    final unit = TextEditingController(text: 'Vaccine Fridge');
    final action = TextEditingController(text: 'Routine check');
    PowerState power = PowerState.gridOn;

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: const Text('Temperature check'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: unit, decoration: const InputDecoration(labelText: 'Unit')),
              TextField(
                controller: temperature,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Temperature °C'),
              ),
              DropdownButtonFormField<PowerState>(
                initialValue: power,
                items: PowerState.values
                    .map((value) => DropdownMenuItem(value: value, child: Text(value.name)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) setDialogState(() => power = value);
                },
              ),
              TextField(controller: action, decoration: const InputDecoration(labelText: 'Action / note')),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')),
            FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Save')),
          ],
        ),
      ),
    );

    if (saved == true) {
      final value = double.tryParse(temperature.text);
      if (value == null || !value.isFinite) return;
      await LocalStore.addLog(
        TemperatureRecord(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          unit: unit.text.trim(),
          temperatureC: value,
          power: power,
          action: action.text.trim(),
          createdAt: DateTime.now(),
        ),
      );
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        pageTitle('Temperature & excursion log', 'Offline readings, power state and response'),
        const SizedBox(height: 14),
        FilledButton.icon(onPressed: _add, icon: const Icon(Icons.add), label: const Text('Record temperature check')),
        const SizedBox(height: 12),
        ...rows.map(
          (record) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: panel(
              context,
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(record.unit),
                subtitle: Text(
                  '${DateFormat('d MMM yyyy, HH:mm').format(record.createdAt)} • ${record.power.name} • ${record.action}',
                ),
                trailing: Text(
                  '${record.temperatureC.toStringAsFixed(1)}°C',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

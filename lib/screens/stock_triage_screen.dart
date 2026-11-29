part of '../main.dart';

class StockPage extends StatefulWidget {
  const StockPage({super.key});

  @override
  State<StockPage> createState() => _StockPageState();
}

class _StockPageState extends State<StockPage> {
  List<StockBatch> rows = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final result = await LocalStore.stock();
    if (mounted) setState(() => rows = result);
  }

  Future<void> _add() async {
    final name = TextEditingController();
    final lot = TextEditingController();
    final unit = TextEditingController(text: 'Vaccine Fridge');
    final quantity = TextEditingController(text: '1');
    String sensitivity = 'High';
    DateTime expiry = DateTime.now().add(const Duration(days: 180));

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: const Text('Add stock batch'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: name, decoration: const InputDecoration(labelText: 'Product name')),
                TextField(controller: lot, decoration: const InputDecoration(labelText: 'Lot number')),
                TextField(controller: unit, decoration: const InputDecoration(labelText: 'Unit')),
                TextField(controller: quantity, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Quantity')),
                DropdownButtonFormField<String>(
                  initialValue: sensitivity,
                  items: ['High', 'Medium', 'Standard']
                      .map((value) => DropdownMenuItem(value: value, child: Text(value)))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) setDialogState(() => sensitivity = value);
                  },
                ),
                TextButton(
                  onPressed: () async {
                    final selected = await showDatePicker(
                      context: dialogContext,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 3650)),
                      initialDate: expiry,
                    );
                    if (selected != null) setDialogState(() => expiry = selected);
                  },
                  child: Text('Expiry ${DateFormat.yMMMd().format(expiry)}'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')),
            FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Save')),
          ],
        ),
      ),
    );

    if (saved == true && name.text.trim().isNotEmpty) {
      await LocalStore.addStock(
        StockBatch(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          name: name.text.trim(),
          lot: lot.text.trim(),
          unit: unit.text.trim(),
          expiry: expiry,
          sensitivity: sensitivity,
          quantity: int.tryParse(quantity.text) ?? 1,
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
        pageTitle('At-risk stock triage', 'Track lots, expiry, sensitivity and unit assignment'),
        const SizedBox(height: 14),
        FilledButton.icon(onPressed: _add, icon: const Icon(Icons.add), label: const Text('Add stock batch')),
        const SizedBox(height: 12),
        ...rows.map(
          (batch) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: panel(
              context,
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.inventory_2, color: batch.sensitivity == 'High' ? Colors.orange : null),
                title: Text(batch.name),
                subtitle: Text(
                  'Lot ${batch.lot} • ${batch.unit}\nExpires ${DateFormat.yMMMd().format(batch.expiry)} • Qty ${batch.quantity} • ${batch.sensitivity}',
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

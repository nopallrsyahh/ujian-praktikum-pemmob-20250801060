import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../l10n/app_localizations.dart';
import '../services/location_service.dart';

class AddExpenseResult {
  final String title;
  final int amount;
  final double latitude;
  final double longitude;

  const AddExpenseResult({
    required this.title,
    required this.amount,
    required this.latitude,
    required this.longitude,
  });
}

class AddExpensePage extends StatefulWidget {
  final LocationService locationService;

  const AddExpensePage({
    super.key,
    required this.locationService,
  });

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  double _latitude = AppConstants.fallbackLatitude;
  double _longitude = AppConstants.fallbackLongitude;
  bool _hasCapturedLocation = false;
  bool _isGettingLocation = false;
  bool _isSaving = false;

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _fetchLocation() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isGettingLocation = true);

    final result = await widget.locationService.getCurrentLocation();

    if (!mounted) return;
    setState(() {
      _latitude = result.latitude;
      _longitude = result.longitude;
      _hasCapturedLocation = true;
      _isGettingLocation = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result.isFallback ? l10n.locationFallback : l10n.locationCaptured,
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    // Jika pengguna belum menekan tombol LBS, ambil lokasi secara otomatis
    if (!_hasCapturedLocation) {
      final result = await widget.locationService.getCurrentLocation();
      _latitude = result.latitude;
      _longitude = result.longitude;
    }

    if (!mounted) return;
    final int parsedAmount = int.parse(_amountController.text.trim());
    Navigator.of(context).pop(
      AddExpenseResult(
        title: _titleController.text.trim(),
        amount: parsedAmount,
        latitude: _latitude,
        longitude: _longitude,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('${l10n.addExpense} - ${AppConstants.studentNim}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: l10n.expenseName,
                  hintText: l10n.enterExpenseName,
                  prefixIcon: const Icon(Icons.receipt_long),
                  helperText: l10n.nimAutoNote,
                  helperMaxLines: 2,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return l10n.emptyNameError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.amount,
                  hintText: l10n.enterAmount,
                  prefixIcon: const Icon(Icons.attach_money),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return l10n.emptyAmountError;
                  }
                  final parsed = int.tryParse(value.trim());
                  if (parsed == null || parsed <= 0) {
                    return l10n.invalidAmountError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 22),

              // Kartu Lokasi LBS
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            l10n.location,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${l10n.latitude}: $_latitude\n${l10n.longitude}: $_longitude',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: _isGettingLocation ? null : _fetchLocation,
                          icon: _isGettingLocation
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.my_location),
                          label: Text(
                            _isGettingLocation
                                ? l10n.gettingLocation
                                : l10n.getLocation,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
              ElevatedButton.icon(
                onPressed: _isSaving ? null : _submit,
                icon: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.save),
                label: Text(l10n.saveExpense),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

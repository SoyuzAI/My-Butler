import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:my_butler_client/my_butler_client.dart';
import '../../../../main.dart';
import '../data/subscription_provider.dart';

class AddEditSubscriptionScreen extends ConsumerStatefulWidget {
  final Subscription? subscription;
  const AddEditSubscriptionScreen({super.key, this.subscription});

  @override
  ConsumerState<AddEditSubscriptionScreen> createState() => _AddEditSubscriptionScreenState();
}

class _AddEditSubscriptionScreenState extends ConsumerState<AddEditSubscriptionScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _categoryController;
  late TextEditingController _amountController;
  
  late String _currency;
  late String _billingCycle;
  late String _status;
  late DateTime _renewalDate;
  
  bool _isLoading = false;
  
  static const List<String> _categories = [
    'Entertainment',
    'Utilities',
    'Housing',
    'Health & Fitness',
    'Insurance',
    'Software',
    'Groceries',
    'Transport',
    'Education',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    final sub = widget.subscription;
    _nameController = TextEditingController(text: sub?.name ?? '');
    _categoryController = TextEditingController(text: sub?.category ?? '');
    _amountController = TextEditingController(text: sub?.amount.toString() ?? '');
    _currency = sub?.currency ?? 'USD';
    _billingCycle = sub?.billingCycle ?? 'monthly';
    _status = sub?.status ?? 'active';
    _renewalDate = sub?.renewalDate ?? DateTime.now().add(const Duration(days: 30));
  }
  
  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.subscription == null ? 'Add Subscription' : 'Edit Subscription')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              Autocomplete<String>(
                optionsBuilder: (TextEditingValue textEditingValue) {
                  if (textEditingValue.text == '') {
                    return const Iterable<String>.empty();
                  }
                  return _categories.where((String option) {
                    return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                  });
                },
                onSelected: (String selection) {
                  _categoryController.text = selection;
                },
                fieldViewBuilder: (context, fieldTextEditingController, focusNode, onFieldSubmitted) {
                  // Sync the controller with our existing one if it's not already synced
                  if (fieldTextEditingController.text != _categoryController.text) {
                     fieldTextEditingController.text = _categoryController.text;
                  }
                  
                  return TextFormField(
                    controller: fieldTextEditingController,
                    focusNode: focusNode,
                    onFieldSubmitted: (String value) {
                      onFieldSubmitted();
                      _categoryController.text = value; // Update our main controller
                    },
                    onChanged: (String value) {
                      _categoryController.text = value; // Update our main controller on type
                    },
                    decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                  );
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _amountController,
                      decoration: const InputDecoration(labelText: 'Amount', border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                      validator: (v) => v == null || double.tryParse(v) == null ? 'Invalid amount' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  DropdownButton<String>(
                    value: _currency,
                    items: ['USD', 'EUR', 'GBP'].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                    onChanged: (v) => setState(() => _currency = v!),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _billingCycle,
                decoration: const InputDecoration(labelText: 'Billing Cycle', border: OutlineInputBorder()),
                items: ['monthly', 'yearly'].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (v) => setState(() => _billingCycle = v!),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _status,
                decoration: const InputDecoration(labelText: 'Status', border: OutlineInputBorder()),
                items: ['active', 'cancelled', 'paused'].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (v) => setState(() => _status = v!),
              ),
              const SizedBox(height: 16),
              ListTile(
                title: const Text('Renewal Date'),
                subtitle: Text(DateFormat.yMMMd().format(_renewalDate)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _renewalDate,
                    firstDate: DateTime.now().subtract(const Duration(days: 365)),
                    lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
                  );
                  if (picked != null) setState(() => _renewalDate = picked);
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isLoading ? null : _save,
                child: _isLoading ? const CircularProgressIndicator() : Text(widget.subscription == null ? 'Save Subscription' : 'Update Subscription'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final isEditing = widget.subscription != null;
      final userId = ref.read(userProvider).value!.id!;
      final sub = Subscription(
        id: isEditing ? widget.subscription!.id : null,
        userId: userId, 
        name: _nameController.text,
        category: _categoryController.text.isEmpty ? 'General' : _categoryController.text,
        amount: double.parse(_amountController.text),
        currency: _currency,
        billingCycle: _billingCycle,
        renewalDate: _renewalDate,
        status: _status,
        createdAt: isEditing ? widget.subscription!.createdAt : DateTime.now(),
      );

      if (isEditing) {
         await client.subscription.updateSubscription(sub);
      } else {
         await client.subscription.createSubscription(sub);
      }
      
      if (mounted) {
         ref.refresh(subscriptionListProvider);
         Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}

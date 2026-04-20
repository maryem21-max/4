import 'package:flutter/material.dart';

import '../services/supabase_service.dart';

class RequestFormScreen extends StatefulWidget {
  const RequestFormScreen({super.key});

  @override
  State<RequestFormScreen> createState() => _RequestFormScreenState();
}

class _RequestFormScreenState extends State<RequestFormScreen> {
  final _titleCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController();
  final _budgetCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();

  final _service = SupabaseService();
  bool _loading = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descriptionCtrl.dispose();
    _categoryCtrl.dispose();
    _budgetCtrl.dispose();
    _cityCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _loading = true);
    try {
      await _service.createRequest(
        title: _titleCtrl.text.trim(),
        description: _descriptionCtrl.text.trim(),
        category: _categoryCtrl.text.trim(),
        budget: double.tryParse(_budgetCtrl.text.trim()),
        city: _cityCtrl.text.trim(),
      );
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nouvelle demande')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _titleCtrl,
            decoration: const InputDecoration(labelText: 'Titre'),
          ),
          TextField(
            controller: _descriptionCtrl,
            decoration: const InputDecoration(labelText: 'Description'),
            maxLines: 3,
          ),
          TextField(
            controller: _categoryCtrl,
            decoration: const InputDecoration(labelText: 'Catégorie'),
          ),
          TextField(
            controller: _budgetCtrl,
            decoration: const InputDecoration(labelText: 'Budget (€)'),
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: _cityCtrl,
            decoration: const InputDecoration(labelText: 'Ville'),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _loading ? null : _save,
            child: Text(_loading ? 'Envoi...' : 'Publier'),
          ),
        ],
      ),
    );
  }
}

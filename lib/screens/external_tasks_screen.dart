import 'package:flutter/material.dart';

import '../models/external_todo.dart';
import '../services/external_todo_service.dart';

/// Screen External Task Feed: data todo dari REST API publik (Bab 6).
class ExternalTasksScreen extends StatefulWidget {
  const ExternalTasksScreen({super.key, this.service});

  /// Bisa diganti fake service saat testing.
  final ExternalTodoService? service;

  @override
  State<ExternalTasksScreen> createState() => _ExternalTasksScreenState();
}

class _ExternalTasksScreenState extends State<ExternalTasksScreen> {
  late final ExternalTodoService _service =
      widget.service ?? ExternalTodoService();

  bool _isLoading = false;
  String? _errorMessage;
  List<ExternalTodo> _todos = [];

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  Future<void> _loadTodos() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await _service.fetchTodos();

      if (mounted) {
        setState(() {
          _todos = result;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _errorMessage = 'Data belum dapat dimuat. Silakan coba lagi.';
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('External Task Feed')),
      body: SafeArea(child: _buildContent()),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.cloud_off,
                size: 48,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 12),
              Text(_errorMessage!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: _loadTodos,
                child: const Text('Coba lagi'),
              ),
            ],
          ),
        ),
      );
    }

    if (_todos.isEmpty) {
      return const Center(child: Text('Belum ada data eksternal.'));
    }

    return RefreshIndicator(
      onRefresh: _loadTodos,
      child: ListView.builder(
        itemCount: _todos.length,
        itemBuilder: (context, index) {
          final todo = _todos[index];

          return ListTile(
            leading: Icon(
              todo.completed
                  ? Icons.check_circle
                  : Icons.radio_button_unchecked,
            ),
            title: Text(todo.title),
            subtitle: Text('External ID: ${todo.id}'),
          );
        },
      ),
    );
  }
}

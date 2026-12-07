import 'package:flutter/material.dart';

import '../data/local_preferences_repository.dart';
import '../models/user_preferences.dart';

/// Screen preferensi belajar (Bab 5).
///
/// Tiga kelompok state sengaja dipisah agar mudah dijelaskan saat code defense:
/// 1. data domain  : [_preferences]
/// 2. state proses : [_isLoading], [_isSaving], [_isResetting]
/// 3. state gagal  : [_errorMessage]
class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key, this.repository});

  /// Bisa diganti fake repository saat testing.
  final LocalPreferencesRepository? repository;

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  late final LocalPreferencesRepository _repository =
      widget.repository ?? LocalPreferencesRepository();

  UserPreferences _preferences = UserPreferences.defaults;
  bool _isLoading = true;
  bool _isSaving = false;
  bool _isResetting = false;
  String? _errorMessage;

  bool get _isBusy => _isSaving || _isResetting;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final value = await _repository.load();
      if (!mounted) return;
      setState(() {
        _preferences = value;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'Preferensi belum dapat dimuat.';
      });
    }
  }

  Future<void> _save() async {
    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    try {
      await _repository.save(_preferences);
      if (!mounted) return;
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preferensi tersimpan.')),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _errorMessage = 'Preferensi belum berhasil disimpan. Coba lagi.';
      });
    }
  }

  Future<void> _reset() async {
    setState(() {
      _isResetting = true;
      _errorMessage = null;
    });

    try {
      await _repository.clear();
      if (!mounted) return;
      setState(() {
        _preferences = UserPreferences.defaults;
        _isResetting = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preferensi kembali ke default.')),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isResetting = false;
        _errorMessage = 'Preferensi belum berhasil direset.';
      });
    }
  }

  void _updateDailyTarget(double value) {
    setState(() {
      _preferences = _preferences.copyWith(dailyTargetMinutes: value.round());
    });
  }

  void _updateReminder(bool value) {
    setState(() {
      _preferences = _preferences.copyWith(reminderEnabled: value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Preferensi Belajar')),
      body: SafeArea(child: _buildBody()),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return _ErrorView(message: _errorMessage!, onRetry: _load);
    }
    return _buildForm();
  }

  Widget _buildForm() {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text('Target Belajar Harian', style: textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              '${_preferences.dailyTargetMinutes} menit per hari',
              style: textTheme.headlineSmall,
            ),
            Slider(
              value: _preferences.dailyTargetMinutes.toDouble(),
              min: UserPreferences.minTargetMinutes.toDouble(),
              max: UserPreferences.maxTargetMinutes.toDouble(),
              divisions: UserPreferences.targetDivisions,
              label: '${_preferences.dailyTargetMinutes} menit',
              onChanged: _isBusy ? null : _updateDailyTarget,
            ),
            const SizedBox(height: 8),
            Card(
              child: SwitchListTile(
                secondary: const Icon(Icons.notifications_active_outlined),
                title: const Text('Aktifkan pengingat'),
                subtitle: const Text('Ingatkan saya saat target harian belum tercapai'),
                value: _preferences.reminderEnabled,
                onChanged: _isBusy ? null : _updateReminder,
              ),
            ),
            const SizedBox(height: 8),
            if (_errorMessage != null) ...[
              Text(
                _errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
              const SizedBox(height: 8),
            ],
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _isBusy ? null : _save,
              icon: _isSaving
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_outlined),
              label: Text(_isSaving ? 'Menyimpan...' : 'Simpan Preferensi'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _isBusy ? null : _reset,
              icon: _isResetting
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.restart_alt),
              label: Text(
                _isResetting ? 'Mereset...' : 'Reset ke Default',
              ),
            ),
            const SizedBox(height: 16),
            const _HintCard(),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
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
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(onPressed: onRetry, child: const Text('Coba lagi')),
          ],
        ),
      ),
    );
  }
}

class _HintCard extends StatelessWidget {
  const _HintCard();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Cara menguji persistence', style: textTheme.titleSmall),
            const SizedBox(height: 8),
            Text(
              '1. Ubah target atau switch, lalu tekan Simpan Preferensi.\n'
              '2. Tutup aplikasi (bukan sekadar pindah layar).\n'
              '3. Buka lagi, lalu masuk ke Preferensi Belajar.\n'
              'Nilai terakhir harus muncul kembali.',
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

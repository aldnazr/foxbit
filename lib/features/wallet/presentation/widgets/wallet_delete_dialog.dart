import 'package:material_ui/material_ui.dart';

Future<bool> confirmDeleteWallet(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      final theme = Theme.of(ctx);

      return Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Hapus alamat?',
                  style:
                      theme.dialogTheme.titleTextStyle ??
                      theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                Text(
                  'Alamat akan dihapus dari daftar.',
                  style:
                      theme.dialogTheme.contentTextStyle ??
                      theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                OutlinedButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: const Text('Batal'),
                ),
                const SizedBox(height: 14),
                FilledButton(
                  onPressed: () => Navigator.of(ctx).pop(true),
                  child: const Text('Hapus'),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
  return result ?? false;
}

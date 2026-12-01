import 'package:material_ui/material_ui.dart';
import 'package:foxbit/shared/widgets/error_handler.dart';

class RwaListErrorSliver extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const RwaListErrorSliver({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: ErrorHandler(errorText: message, onPressed: onRetry),
    );
  }
}

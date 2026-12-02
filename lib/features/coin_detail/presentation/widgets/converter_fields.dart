import 'package:foxbit/shared/widgets/outlined_text_field.dart';
import 'package:material_ui/material_ui.dart';

class const ConverterFields({
  super.key,
  required final TextEditingController coinController,
  required final TextEditingController currencyController,
  required final String imageUrl,
  required final String currencyLabel,
  required final ValueChanged<String> onCoinChanged,
  required final ValueChanged<String> onCurrencyChanged,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedTextField(
            controller: coinController,
            prefixIcon: Padding(
              padding: const EdgeInsets.all(12.0),
              child: CircleAvatar(
                radius: 1,
                foregroundImage: NetworkImage(imageUrl),
                foregroundColor: Colors.transparent,
              ),
            ),
            onChanged: onCoinChanged,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: OutlinedTextField(
            controller: currencyController,
            prefixIcon: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  currencyLabel,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            onChanged: onCurrencyChanged,
          ),
        ),
      ],
    );
  }
}

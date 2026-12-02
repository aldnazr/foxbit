import 'package:material_ui/material_ui.dart';
import 'package:foxbit/core/utils/util.dart';

class const NullText({
  super.key,
  final String? text,
  final bool isShrink = true,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return text == null && isShrink
        ? SizedBox.shrink()
        : Container(
            width: 44,
            height: 20,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: defaultContainer(context),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              text ?? '',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: defaultTertiaryColor(context),
              ),
            ),
          );
  }
}

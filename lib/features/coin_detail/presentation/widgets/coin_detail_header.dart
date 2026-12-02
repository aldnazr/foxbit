import 'package:foxbit/app/design/app_design.dart';
import 'package:foxbit/core/utils/util.dart';
import 'package:material_ui/material_ui.dart';

class const CoinDetailHeader({
  super.key,
  required final String image,
  required final String symbol,
  required final String name,
  required final int? rank,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (image.isNotEmpty)
          CircleAvatar(
            radius: 14,
            backgroundImage: NetworkImage(
              image.replaceAll('/large/', '/small/'),
            ),
            backgroundColor: Colors.transparent,
          ),
        const SizedBox(width: 7),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  symbol.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 4),
                if (rank != null)
                  Card.filled(
                    color: defaultPrimaryContainer(context),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppDesign.r8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Text(
                        '#$rank',
                        style: TextStyle(
                          fontSize: 11,
                          color: defaultOnPrimaryContainer(context),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(
              width: 150,
              child: Text(
                name,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  color: defaultOnPrimaryContainer(context),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

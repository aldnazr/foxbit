import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class RwaListSkeleton extends StatelessWidget {
  const RwaListSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer.sliver(
      child: SliverList.builder(
        itemCount: 8,
        itemBuilder: (context, index) => const ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 20),
          leading: Bone.circle(size: 40),
          title: Bone.text(words: 2),
          subtitle: Bone.text(words: 1),
          trailing: Bone(width: 80, height: 32, uniRadius: 8),
        ),
      ),
    );
  }
}

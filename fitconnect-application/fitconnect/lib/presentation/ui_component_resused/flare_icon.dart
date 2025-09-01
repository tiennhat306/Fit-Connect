import 'package:flutter/widgets.dart';
import 'package:fitconnect/presentation/screens/asset_links.dart';
import 'package:fitconnect/presentation/helper_widgets/icon_custom.dart';

Widget buildFlareIcon() {
  return const Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      IconCustom(
        svgIcon: flareIcon,
        width: 48,
        height: 48,
        color: Color.fromARGB(255, 246, 140, 2),
      ),
    ],
  );
}
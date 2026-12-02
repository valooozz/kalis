import 'package:flutter/material.dart';

class BackAwareFlexibleSpaceBar extends StatelessWidget {
  final Widget title;

  const BackAwareFlexibleSpaceBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final settings = context
            .dependOnInheritedWidgetOfExactType<FlexibleSpaceBarSettings>()!;
        final extentRange = settings.maxExtent - settings.minExtent;
        final collapseProgress = extentRange == 0
            ? 1.0
            : (1 - (settings.currentExtent - settings.minExtent) / extentRange)
                  .clamp(0.0, 1.0);
        final startPadding = 16 + (64 - 16) * collapseProgress;

        return FlexibleSpaceBar(
          centerTitle: false,
          title: title,
          titlePadding: EdgeInsetsDirectional.only(
            start: startPadding,
            bottom: 14,
          ),
        );
      },
    );
  }
}

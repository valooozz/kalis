import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kalis/widgets/back_aware_flexible_space_bar.dart';

void main() {
  testWidgets('title moves beside the back button as the bar collapses', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => Scaffold(
                      body: CustomScrollView(
                        slivers: [
                          SliverAppBar(
                            pinned: true,
                            expandedHeight: 180,
                            flexibleSpace: const BackAwareFlexibleSpaceBar(
                              title: Text('Page'),
                            ),
                          ),
                          const SliverToBoxAdapter(
                            child: SizedBox(height: 1000),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);

    final expandedTitleLeft = tester.getTopLeft(find.text('Page')).dx;
    expect(expandedTitleLeft, closeTo(16, 1));

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
    await tester.pumpAndSettle();

    final collapsedTitleLeft = tester.getTopLeft(find.text('Page')).dx;
    expect(collapsedTitleLeft, closeTo(72, 1));
  });
}

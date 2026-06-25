import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_hello_personalized/main.dart';

void main() {
  testWidgets('Magic Hello App Test', (WidgetTester tester) async {
    await tester.pumpWidget(const MagicHelloApp());

    expect(find.text('✨ 巴拉巴拉小魔仙 ✨'), findsOneWidget);
    expect(find.text('🌟 魔法时刻降临！🌟'), findsOneWidget);
    expect(find.text('✨ 小魔仙档案 ✨'), findsOneWidget);
    expect(find.text('雷雅倩'), findsOneWidget);
    expect(find.text('20231060118'), findsOneWidget);
    expect(find.text('第一组'), findsOneWidget);
  });

  testWidgets('Magic Power Button Test', (WidgetTester tester) async {
    await tester.pumpWidget(const MagicHelloApp());

    expect(find.text('⚡ 魔法能量: 0 ⚡'), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    expect(find.text('⚡ 魔法能量: 1 ⚡'), findsOneWidget);
  });

  testWidgets('Class List Toggle Test', (WidgetTester tester) async {
    await tester.pumpWidget(const MagicHelloApp());

    expect(find.text('🎓 第一组打卡名单'), findsNothing);

    await tester.tap(find.text('查看全班打卡'));
    await tester.pump();

    expect(find.text('🎓 第一组打卡名单'), findsOneWidget);
  });

  testWidgets('Check In Toggle Test', (WidgetTester tester) async {
    await tester.pumpWidget(const MagicHelloApp());

    await tester.tap(find.text('查看全班打卡'));
    await tester.pump();

    expect(find.byIcon(Icons.check_circle), findsNWidgets(6));
    expect(find.byIcon(Icons.circle_outlined), findsNWidgets(4));
  });
}

import 'package:bag_catalog/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'Ссылка открывает карточку, неизвестный артикул ведёт в каталог по кнопке',
    (tester) async {
      await tester.pumpWidget(const BagCatalogApp());
      await tester.pumpAndSettle();
      expect(find.text('Каталог сумок'), findsOneWidget);

      Future<void> openLink(String id) async {
        final channel = SystemChannels.navigation;
        final message = MethodCall('pushRouteInformation', {
          'location': 'flutterdemo://catalog/products/$id',
        });
        await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
          channel.name,
          channel.codec.encodeMethodCall(message),
          null,
        );
        await tester.pumpAndSettle();
      }

      await openLink('42');
      expect(find.text('Classic Flap'), findsOneWidget);
      expect(find.text('Карточка сумки'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Артикул 42'),
        180,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('Артикул 42'), findsOneWidget);

      await openLink('999');
      expect(find.text('Сумка не найдена'), findsOneWidget);
      expect(
        find.text('В каталоге нет сумки с артикулом 999.'),
        findsOneWidget,
      );

      await tester.tap(find.text('В каталог'));
      await tester.pumpAndSettle();
      expect(find.text('Каталог сумок'), findsOneWidget);
      expect(find.text('Classic Flap'), findsOneWidget);
      expect(find.text('Birkin 30'), findsOneWidget);
    },
  );
}

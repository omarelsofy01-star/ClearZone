import 'package:clearzone_app/main.dart';
import 'package:clearzone_app/ui/features/services/view_models/services_view_model.dart';
import 'package:clearzone_app/domain/models/service_item.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('ServicesViewModel filters by category and search query', () {
    final vm = ServicesViewModel();
    expect(vm.filteredServices.length, 7);

    vm.selectCategory(ServiceCategory.cleaning);
    expect(vm.filteredServices.length, 2);

    vm.selectCategory(ServiceCategory.all);
    vm.updateSearchQuery('MEP');
    expect(vm.filteredServices.length, 1);
    expect(vm.filteredServices.first.id, 'engineering-maintenance');

    vm.clearFilters();
    expect(vm.filteredServices.length, 7);
  });

  testWidgets('ClearzoneApp renders adaptive desktop shell and switches tabs',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ClearzoneApp(skipSplash: true));
    await tester.pumpAndSettle();

    expect(find.text('CLEAR AS CRYSTAL'), findsWidgets);
    expect(find.text('What We Do'.toUpperCase()), findsOneWidget);

    await tester.tap(find.text('Services').first);
    await tester.pumpAndSettle();
    expect(find.text('Commercial Cleaning Services'), findsOneWidget);
    expect(find.text('Engineering & Maintenance'), findsOneWidget);

    await tester.tap(find.text('Sectors').first);
    await tester.pumpAndSettle();
    expect(
      find.text('Tailored Solutions for Every Property Type'),
      findsOneWidget,
    );

    await tester.tap(find.text('Contact').first);
    await tester.pumpAndSettle();
    expect(find.text('INFO@CLEARZONE.CO'), findsWidgets);
    expect(find.text('+201274441055'), findsWidgets);
  });

  testWidgets('ClearzoneApp renders mobile bottom navigation without overflow',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ClearzoneApp(skipSplash: true));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('HOME'), findsNothing);
    expect(find.text('Home'), findsOneWidget);

    await tester.tap(find.text('Requests'));
    await tester.pumpAndSettle();
    expect(find.text('NEW CONSULTATION BRIEF'), findsOneWidget);
  });
}

import 'package:bork_app/services/asset_service.dart';
import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/widgets/searchable_dropdown.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('loads breed options from the bundled JSON asset',
      (tester) async {
    final options = await tester.runAsync(
          () => const AssetService().loadJsonList<DropdownOption>(
            dogBreedsAssetPath,
            DropdownOption.fromJson,
          ),
        ) ??
        const <DropdownOption>[];

    expect(options, isNotEmpty);
    expect(
      options.any(
        (option) =>
            option.value == 'affenpinscher' && option.label == 'Affenpinscher',
      ),
      isTrue,
    );
    expect(
      options.any((option) => option.matches('Atlas Mountain Dog')),
      isTrue,
    );
  });
}

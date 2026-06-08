import 'package:flutter_test/flutter_test.dart';
import 'package:twitter_app/feature/home/cubit/home_cubit.dart';

void main() {
  group('HomeCubit', () {
    test('starts with the first tab selected', () {
      final cubit = HomeCubit();

      expect(cubit.state.selectedIndex, 0);
    });

    test('updates selected tab index', () {
      final cubit = HomeCubit();

      cubit.changeTab(3);

      expect(cubit.state.selectedIndex, 3);
    });
  });
}

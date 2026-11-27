import 'package:aquaflow/core/shared/masters/master_validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MasterValidators.positiveAmount', () {
    test('accepts finite positive amounts', () {
      expect(MasterValidators.positiveAmount('1'), isNull);
      expect(MasterValidators.positiveAmount('125.50'), isNull);
    });

    test('rejects zero, negative and non-finite values', () {
      expect(MasterValidators.positiveAmount('0'), isNotNull);
      expect(MasterValidators.positiveAmount('-5'), isNotNull);
      expect(MasterValidators.positiveAmount('NaN'), isNotNull);
      expect(MasterValidators.positiveAmount('Infinity'), isNotNull);
      expect(MasterValidators.positiveAmount('-Infinity'), isNotNull);
    });
  });
}

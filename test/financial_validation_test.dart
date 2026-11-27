import 'package:aquaflow/features/expenses/application/expense_validation_service.dart';
import 'package:aquaflow/features/expenses/domain/expense_input.dart';
import 'package:aquaflow/features/orders/application/order_validation_service.dart';
import 'package:aquaflow/features/orders/domain/order_input.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const orderValidator = OrderValidationService();
  const expenseValidator = ExpenseValidationService();

  OrderInput order({num amount = 100, num paidAmount = 0, int loadCount = 1}) => OrderInput(
        orderDate: DateTime(2026, 11, 27),
        orderTime: DateTime(2026, 11, 27, 10),
        customerId: 'customer',
        locationId: 'location',
        waterPointId: 'water-point',
        vehicleId: 'vehicle',
        driverId: 'driver',
        loadCount: loadCount,
        amount: amount,
        paidAmount: paidAmount,
        paymentStatus: 'pending',
        deliveryStatus: 'pending',
      );

  ExpenseInput expense({num amount = 50}) => ExpenseInput(
        expenseDate: DateTime(2026, 11, 27),
        expenseCategoryId: 'fuel',
        amount: amount,
      );

  test('orders reject non-finite total amounts', () {
    expect(orderValidator.validateForSave(order(amount: double.nan)).isFailure, isTrue);
    expect(orderValidator.validateForSave(order(amount: double.infinity)).isFailure, isTrue);
  });

  test('paid amount rejects NaN and infinity', () {
    expect(orderValidator.validateForSave(order(paidAmount: double.nan)).isFailure, isTrue);
    expect(orderValidator.validateForSave(order(paidAmount: double.infinity)).isFailure, isTrue);
  });

  test('orders require at least one load', () {
    expect(orderValidator.validateForSave(order(loadCount: 0)).isFailure, isTrue);
    expect(orderValidator.validateForSave(order(loadCount: 1)).isSuccess, isTrue);
  });

  test('finite valid order amounts are accepted', () {
    expect(orderValidator.validateForSave(order(amount: 100, paidAmount: 25)).isSuccess, isTrue);
  });

  test('expenses reject NaN and infinity', () {
    expect(expenseValidator.validateForSave(expense(amount: double.nan)).isFailure, isTrue);
    expect(expenseValidator.validateForSave(expense(amount: double.infinity)).isFailure, isTrue);
  });

  test('finite positive expenses are accepted', () {
    expect(expenseValidator.validateForSave(expense(amount: 50)).isSuccess, isTrue);
  });
}

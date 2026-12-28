import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/inputs/custom_pin_input.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pinput/pinput.dart';

Widget _wrap(Widget child) => MaterialApp(
  theme: AppTheme.light,
  home: Scaffold(
    body: Padding(
      padding: const EdgeInsets.all(20),
      child: child,
    ),
  ),
);

void main() {
  group('CustomPinInput', () {
    testWidgets(
      'renders default Pinput with length 6 and triggers onChanged & onCompleted',
      (tester) async {
        String? changedValue;
        String? completedValue;

        await tester.pumpWidget(
          _wrap(
            CustomPinInput(
              autofocus: false,
              onChanged: (value) => changedValue = value,
              onCompleted: (value) => completedValue = value,
            ),
          ),
        );

        final pinput = tester.widget<Pinput>(find.byType(Pinput));
        expect(pinput.length, 6);

        await tester.enterText(find.byType(EditableText), '123456');
        await tester.pump();

        expect(changedValue, '123456');
        expect(completedValue, '123456');
      },
    );

    testWidgets('readOnly renders Pinput with PinInputMode.readOnly', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const CustomPinInput(
            autofocus: false,
            readOnly: true,
          ),
        ),
      );

      final pinput = tester.widget<Pinput>(find.byType(Pinput));
      expect(pinput.inputMode, PinInputMode.readOnly);
    });

    testWidgets(
      'validator renders PinputFormField and displays error on failed validate',
      (tester) async {
        final formKey = GlobalKey<FormState>();

        await tester.pumpWidget(
          _wrap(
            Form(
              key: formKey,
              child: CustomPinInput(
                autofocus: false,
                validator: (value) =>
                    value == '654321' ? null : 'Invalid verification code',
              ),
            ),
          ),
        );

        expect(find.byType(PinputFormField), findsOneWidget);

        expect(formKey.currentState!.validate(), isFalse);
        await tester.pump();

        expect(find.text('Invalid verification code'), findsOneWidget);
      },
    );

    testWidgets(
      'errorText on plain Pinput sets PinValidationInvalid and displays text',
      (tester) async {
        await tester.pumpWidget(
          _wrap(
            const CustomPinInput(
              autofocus: false,
              errorText: 'Server rejected code',
            ),
          ),
        );

        final pinput = tester.widget<Pinput>(find.byType(Pinput));
        expect(pinput.validationState, isA<PinValidationInvalid>());
        expect(find.text('Server rejected code'), findsOneWidget);
      },
    );
  });
}

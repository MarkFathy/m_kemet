import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _TestState {
  final int selected;
  final int unrelated;

  const _TestState({required this.selected, required this.unrelated});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _TestState &&
          other.selected == selected &&
          other.unrelated == unrelated;

  @override
  int get hashCode => Object.hash(selected, unrelated);
}

sealed class _TestEvent {}

class _SelectedChanged extends _TestEvent {
  final int value;

  _SelectedChanged(this.value);
}

class _UnrelatedChanged extends _TestEvent {}

class _TestBloc extends Bloc<_TestEvent, _TestState> {
  _TestBloc() : super(const _TestState(selected: 0, unrelated: 0)) {
    on<_SelectedChanged>(
      (event, emit) =>
          emit(_TestState(selected: event.value, unrelated: state.unrelated)),
    );
    on<_UnrelatedChanged>(
      (event, emit) => emit(
        _TestState(selected: state.selected, unrelated: state.unrelated + 1),
      ),
    );
  }
}

void main() {
  testWidgets(
    'BlocSelector child does not rebuild when the selected slice is unchanged',
    (tester) async {
      final bloc = _TestBloc();
      addTearDown(bloc.close);

      var builds = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider.value(
            value: bloc,
            child: BlocSelector<_TestBloc, _TestState, int>(
              selector: (state) => state.selected,
              builder: (context, selected) {
                builds++;
                return Text('$selected', textDirection: TextDirection.ltr);
              },
            ),
          ),
        ),
      );
      expect(builds, 1);
      expect(find.text('0'), findsOneWidget);

      bloc.add(_UnrelatedChanged());
      await tester.pumpAndSettle();
      expect(builds, 1, reason: 'unrelated field changed, selector must skip');

      bloc.add(_SelectedChanged(7));
      await tester.pumpAndSettle();
      expect(builds, 2);
      expect(find.text('7'), findsOneWidget);
    },
  );
}

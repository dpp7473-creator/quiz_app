// presentation/quiz/bloc/quiz_details_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../domain/entities/quiz_details.dart';
import '../../../../domain/use_cases/get_quiz_details_use_case.dart';

part 'quiz_details_event.dart';
part 'quiz_details_state.dart';
part 'quiz_details_bloc.freezed.dart';

class QuizDetailsBloc extends Bloc<QuizDetailsEvent, QuizDetailsState> {
  final GetQuizDetailsUseCase _getQuizDetailsUseCase;

  QuizDetailsBloc(this._getQuizDetailsUseCase) : super(const _Initial()) {
    on<_LoadQuizDetails>(_onLoadQuizDetails);
  }

  Future<void> _onLoadQuizDetails(
      _LoadQuizDetails event,
      Emitter<QuizDetailsState> emit,
      ) async {
    emit(const _Loading());
    try {
      final quizDetails = await _getQuizDetailsUseCase(event.quizId);
      emit(_Loaded(quizDetails: quizDetails));
    } catch (e) {
      emit(_Error(e.toString()));
    }
  }
}
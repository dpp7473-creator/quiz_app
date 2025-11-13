// presentation/home/bloc/home_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../domain/entities/category.dart';
import '../../../../domain/entities/quiz.dart';
import '../../../../domain/entities/user_progress.dart';
import '../../../../domain/use_cases/get_categories_use_case.dart';
import '../../../../domain/use_cases/get_featured_quizzes_use_case.dart';
import '../../../../domain/use_cases/get_user_progress_use_case.dart';

part 'home_event.dart';
part 'home_state.dart';
part 'home_bloc.freezed.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetUserProgressUseCase _getUserProgressUseCase;
  final GetFeaturedQuizzesUseCase _getFeaturedQuizzesUseCase;
  final GetCategoriesUseCase _getCategoriesUseCase;

  HomeBloc(
      this._getUserProgressUseCase,
      this._getFeaturedQuizzesUseCase,
      this._getCategoriesUseCase,
      ) : super(const _Initial()) {
    on<_Started>(_onStarted);
    on<_Refresh>(_onRefresh);
  }

  Future<void> _onStarted(
      _Started event,
      Emitter<HomeState> emit,
      ) async {
    await _loadData(emit);
  }

  Future<void> _onRefresh(
      _Refresh event,
      Emitter<HomeState> emit,
      ) async {
    await _loadData(emit);
  }

  Future<void> _loadData(Emitter<HomeState> emit) async {
    emit(const _Loading());
    try {
      final userProgress = await _getUserProgressUseCase();
      final featuredQuizzes = await _getFeaturedQuizzesUseCase();
      final categories = await _getCategoriesUseCase();

      emit(_Loaded(
        userProgress: userProgress,
        featuredQuizzes: featuredQuizzes,
        categories: categories,
      ));
    } catch (e) {
      emit(_Error(e.toString()));
    }
  }
}
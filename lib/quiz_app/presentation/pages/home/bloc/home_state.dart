// presentation/home/bloc/home_state.dart
part of 'home_bloc.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;
  const factory HomeState.loading() = _Loading;
  const factory HomeState.loaded({
    required UserProgress userProgress,
    required List<Quiz> featuredQuizzes,
    required List<Category> categories,
  }) = _Loaded;
  const factory HomeState.error(String message) = _Error;
}
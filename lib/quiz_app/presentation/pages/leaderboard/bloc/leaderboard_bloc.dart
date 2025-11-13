// presentation/leaderboard/bloc/leaderboard_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../domain/entities/leaderboard_entry.dart';
import '../../../../domain/use_cases/get_leaderboard_use_case.dart';

part 'leaderboard_event.dart';
part 'leaderboard_state.dart';
part 'leaderboard_bloc.freezed.dart';

class LeaderboardBloc extends Bloc<LeaderboardEvent, LeaderboardState> {
  final GetLeaderboardUseCase _getLeaderboardUseCase;

  LeaderboardBloc(this._getLeaderboardUseCase) : super(const _Initial()) {
    on<_LoadLeaderboard>(_onLoadLeaderboard);
  }

  Future<void> _onLoadLeaderboard(
      _LoadLeaderboard event,
      Emitter<LeaderboardState> emit,
      ) async {
    emit(const _Loading());
    try {
      final leaderboard = await _getLeaderboardUseCase();
      emit(_Loaded(leaderboard: leaderboard));
    } catch (e) {
      emit(_Error(e.toString()));
    }
  }
}
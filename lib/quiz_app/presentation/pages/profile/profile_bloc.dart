// presentation/profile/bloc/profile_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/use_cases/get_user_profile_use_case.dart';
import '../../../domain/use_cases/get_topic_mastery_use_case.dart';
import '../../../domain/use_cases/get_recent_activity_use_case.dart';
import '../../../domain/entities/user_profile.dart';
import '../../../domain/entities/topic_mastery.dart';
import '../../../domain/entities/recent_activity.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetUserProfileUseCase _getUserProfileUseCase;
  final GetTopicMasteryUseCase _getTopicMasteryUseCase;
  final GetRecentActivityUseCase _getRecentActivityUseCase;

  ProfileBloc(
      this._getUserProfileUseCase,
      this._getTopicMasteryUseCase,
      this._getRecentActivityUseCase,
      ) : super(const _Initial()) {
    on<_Load>(_onLoad);
  }

  Future<void> _onLoad(
      _Load event,
      Emitter<ProfileState> emit,
      ) async {
    emit(const _Loading());
    try {
      final userProfile = await _getUserProfileUseCase();
      final topics = await _getTopicMasteryUseCase();
      final activities = await _getRecentActivityUseCase();

      emit(_Loaded(
        userProfile: userProfile,
        topics: topics,
        activities: activities,
      ));
    } catch (e) {
      emit(_Error(e.toString()));
    }
  }
}
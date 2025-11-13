// presentation/profile/bloc/profile_state.dart
part of 'profile_bloc.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = _Initial;
  const factory ProfileState.loading() = _Loading;
  const factory ProfileState.loaded({
    required UserProfile userProfile,
    required List<TopicMastery> topics,
    required List<RecentActivity> activities,
  }) = _Loaded;
  const factory ProfileState.error(String message) = _Error;
}
part of 'get_next_pray_cubit.dart';

@immutable
sealed class GetNextPrayState {}

final class GetNextPrayInitial extends GetNextPrayState {}

final class GetNextPrayLoading extends GetNextPrayState {}

final class GetNextPraySuccess extends GetNextPrayState {
  final NextPrayModel nextPrayModel;

  GetNextPraySuccess(this.nextPrayModel);

 
}

final class GetNextPrayError extends GetNextPrayState {
  final String message;

  GetNextPrayError(this.message);

  

}

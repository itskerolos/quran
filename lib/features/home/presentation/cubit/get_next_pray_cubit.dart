import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';
import 'package:my_quran/features/home/data/models/next_pray_model.dart';

part 'get_next_pray_state.dart';

class GetNextPrayCubit extends Cubit<GetNextPrayState> {
  GetNextPrayCubit() : super(GetNextPrayInitial());

  Future<void> getNextPray() async {
    try {
      emit(GetNextPrayLoading());
      String time = DateFormat("dd-MM-yyyy").format(DateTime.now());
      final response = await Dio().get(
        "https://api.aladhan.com/v1/nextPrayerByAddress/$time?address=Cairo",
      );
      NextPrayModel nextPrayModel = NextPrayModel.fromJson(response.data);
      emit(GetNextPraySuccess(nextPrayModel));
    } on Exception catch (e) {
      emit(GetNextPrayError(e.toString()));
    }
  }
}

import 'dart:async'; // ضروري لاستخدام الـ Timer
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:muslimapp/cubit/cubit-model-muslem.dart';
import 'package:muslimapp/models/muslm-model.dart';
import 'package:muslimapp/service/service-model.dart';

class getdatacubit extends Cubit<getmuslemstate> {
  getdatacubit() : super(nodatastate());
  
  Mouslmmodel? prayerData;
  String? cityName;
  String currentTime = ""; // متغير لتخزين الوقت المحدث
  Timer? _timer; // الموقت

  getdata({required String value}) async {
    try {
      cityName = value;
      prayerData = await muslammodel(Dio()).gettimee(cityname: value);
      
      startTimer(); // ابدأ الموقت بمجرد جلب البيانات
      emit(infodatastate());
    } catch (e) {
      emit(dataerrorstate());
    }
  }

  void startTimer() {
    _timer?.cancel(); // إلغاء أي موقت قديم
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // تحديث الوقت الحالي
      currentTime = DateFormat("h:mm:ss a").format(DateTime.now());
      
      // إرسال حالة جديدة للواجهة لإعادة الرسم
      if (!isClosed) {
        emit(infodatastate()); 
      }
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel(); // إيقاف الموقت عند إغلاق الكيوبيت لحفظ موارد الجهاز
    return super.close();
  }
}
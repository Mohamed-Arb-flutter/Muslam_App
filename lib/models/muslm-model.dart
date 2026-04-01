import 'package:intl/intl.dart';

class Mouslmmodel {
  final String alfajr;
  final String elshroq;
  final String aldahr;
  final String alasr;
  final String alm3rb;
  final String alasha;
  final String day;
  final String monthe;
  final String currentTime;

  Mouslmmodel({
    required this.alfajr,
    required this.elshroq,
    required this.aldahr,
    required this.alasr,
    required this.alm3rb,
    required this.alasha,
    required this.day,
    required this.monthe,
    required this.currentTime,
  });

  factory Mouslmmodel.fromjeson(Map<String, dynamic> jeson) {
    String formatTo12(String time) {
      try {
        String cleanTime = time.split(' ')[0];
        DateTime tempDate = DateFormat("HH:mm").parse(cleanTime);
        return DateFormat("h:mm a").format(tempDate);
      } catch (e) {
        return time;
      }
    }

    var data = jeson['data'];
    var timings = data['timings'];
    var dateInfo = data['date'];

    return Mouslmmodel(
      alfajr: formatTo12(timings['Fajr']),
      elshroq: formatTo12(timings['Sunrise']),
      aldahr: formatTo12(timings['Dhuhr']),
      alasr: formatTo12(timings['Asr']),
      alm3rb: formatTo12(timings['Maghrib']),
      alasha: formatTo12(timings['Isha']),
      day: dateInfo['readable'] ?? "",
      monthe: dateInfo['gregorian']['weekday']['en'] ?? "",
      currentTime: DateFormat("h:mm a").format(DateTime.now()),
    );
  }

  // دالة حساب الصلاة القادمة والوقت المتبقي
  Map<String, String> getNextPrayerData() {
    DateTime now = DateTime.now();
    Map<String, String> prayers = {
      "الفجر": alfajr,
      "الشروق": elshroq,
      "الظهر": aldahr,
      "العصر": alasr,
      "المغرب": alm3rb,
      "العشاء": alasha,
    };

    for (var entry in prayers.entries) {
      DateTime prayerTime = DateFormat("h:mm a").parse(entry.value);
      DateTime fullDate = DateTime(
        now.year,
        now.month,
        now.day,
        prayerTime.hour,
        prayerTime.minute,
      );

      if (fullDate.isAfter(now)) {
        Duration diff = fullDate.difference(now);
        String remaining =
            "${diff.inHours}:${(diff.inMinutes % 60).toString().padLeft(2, '0')}";
        return {"name": entry.key, "remaining": remaining};
      }
    }
    return {
      "name": "الفجر",
      "remaining": "--:--",
    }; // في حالة انتهاء صلوات اليوم
  }
}

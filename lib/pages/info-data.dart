import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muslimapp/cubit/cubit-get-muslam.dart';

class Infodata extends StatelessWidget {
  const Infodata({super.key});

  @override
  Widget build(BuildContext context) {
    // الوصول للـ Cubit لجلب البيانات المخزنة
    var cubit = BlocProvider.of<getdatacubit>(context);
    var data = cubit.prayerData!; // بيانات الـ API

    // حساب الصلاة القادمة والوقت المتبقي باستخدام الدالة الموجودة في الموديل
    var nextPrayer = data.getNextPrayerData();

    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 20),

          // 1. عرض اسم المدينة
          Text(
            cubit.cityName?.toUpperCase() ?? "القاهرة",
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          // 2. عرض التاريخ اليومي
          Text(
            data.day,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),

          const SizedBox(height: 15),

          // 3. الصورة الدائرية
          const CircleAvatar(
            radius: 75,
            backgroundImage: AssetImage('assets/masgad.jpg'),
          ),

          const SizedBox(height: 25),

          // 4. المربع الأزرق المتدرج (التصميم المطلوب)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xff4facfe),
                  Color(0xff00f2fe),
                ], // تدرج أزرق سماوي
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                children: [
                  Text(
                    "صلاة ${nextPrayer['name']}",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    data.currentTime, // الوقت الحالي
                    style: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Divider(
                    color: Colors.white54,
                    thickness: 1,
                    height: 30,
                  ),
                  Text(
                    "متبقي حتى الأذان: ${nextPrayer['remaining']}",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 25),

          // 5. قائمة الصلوات مع الأيقونات
          _buildPrayerTile("الفجر", data.alfajr, Icons.wb_twilight),
          _buildPrayerTile("الشروق", data.elshroq, Icons.wb_sunny_outlined),
          _buildPrayerTile("الظهر", data.aldahr, Icons.wb_sunny),
          _buildPrayerTile("العصر", data.alasr, Icons.cloud_queue),
          _buildPrayerTile("المغرب", data.alm3rb, Icons.nights_stay_outlined),
          _buildPrayerTile("العشاء", data.alasha, Icons.bedtime),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // ودجت مخصص لبناء صفوف الصلوات بشكل متناسق مع الأيقونات
  Widget _buildPrayerTile(String name, String time, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: Card(
        elevation: 0,
        color: Colors.grey[50], // خلفية فاتحة جداً للبطاقات
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
        child: ListTile(
          leading: Icon(icon, color: Colors.blueAccent, size: 28),
          title: Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          trailing: Text(
            time,
            style: const TextStyle(
              color: Colors.blueAccent,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}

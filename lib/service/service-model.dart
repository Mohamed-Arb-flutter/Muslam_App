import 'package:dio/dio.dart';
import 'package:muslimapp/models/muslm-model.dart';

final dio = Dio();

class muslammodel {
  final Dio dio;
  muslammodel(this.dio,);
  Future<Mouslmmodel> gettimee({required String cityname}) async {
    try {
      Response response = await dio.get(
        'https://api.aladhan.com/v1/timingsByCity/22-02-2026?city=$cityname&country=Egypt&method=8',
      );
      Mouslmmodel muslammodel = Mouslmmodel.fromjeson(response.data);
      return muslammodel;
    } on DioException catch (e) {
      final String erromassage =
          e.response?.data['status'] ?? "ops ther was an error try leter ";
      throw Exception(erromassage);
    } catch (e) {
      throw Exception('ops ther was an error try leter ');
    }
  }
}

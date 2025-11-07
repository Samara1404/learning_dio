import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio();

  Future<List<dynamic>> getCharacters() async {
    final response = await dio.get('https://rickandmortyapi.com/api/character');
    return response.data['results'];
  }
}

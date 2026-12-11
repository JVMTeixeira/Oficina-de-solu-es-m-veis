// clima_service.dart
//https://open-meteo.com

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cerradovivo/models/clima.dart';

class ClimaService {
  //Padrao: brasilia-df (-3)

  Future<Clima> buscar({
    double latitude = -15.78, 
    double longitude = -47.93
    }) async {
    final url = Uri.https('api.open-meteo.com', '/v1/forecast',{
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      'current': 'temperature_2m,relative_humidity_2m',
      'timezone': 'America/Sao_Paulo',
    });

    final response = await http.get(url).timeout(const Duration(seconds: 10));
    if(response.statusCode != 200){
      throw Exception('($response.statusCode) - Falha ao buscar clima');
    }
    
    return Clima.fromjson(jsonDecode(response.body) as Map<String, dynamic>);

  }
}
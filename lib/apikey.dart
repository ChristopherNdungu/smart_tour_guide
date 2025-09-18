import 'package:flutter_dotenv/flutter_dotenv.dart';

class Apikey {
  static final String mapsApiKey = dotenv.env['MAPS_API_KEY'] ?? '';
}
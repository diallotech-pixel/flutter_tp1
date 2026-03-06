import 'dart:convert';

import 'package:http/http.dart' as http;

abstract class ApiServices {
  static String _baseUrl = "https://fakestoreapi.com";

  static Future<List<Map<String, dynamic>>> getUser(String endPoint) async {
    try {
      //Appel à l'api
      final reponse = await http.get(Uri.parse("$_baseUrl/$endPoint"));
      if (reponse.statusCode == 200) {
        //Tout s'est bien passé, on peut traiter les données

        final resultat = reponse.body; // Recuperation du corps de la réponse

        //Decodage du résultat
        final contenu = jsonDecode(resultat);
        //Convertir le contenu en une liste de Map<String, dynamic>
        final List<Map<String, dynamic>> liste =
            List<Map<String, dynamic>>.from(contenu);
        // List<int> ids = [10, 45, 4];
        // List<int> converti = List<int>.from(ids);
        return liste;
      } else {
        throw Exception(
          "Erreur lors de la récupération des données: ${reponse.statusCode},Raison : ${reponse.reasonPhrase}",
        );
      }
    } catch (e, stackTrace) {
      print("Une erreur est survenue");
      print(e.toString());
      print(stackTrace);
    }
    return [];
  }
}

import 'dart:convert';
import 'dart:math' hide log;
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../models/task.dart';


class TaskApiService {
  static const String baseUrl = "https://dummyjson.com";

  static Future<List<Task>> fetchTasks() async {

    log("Wysyłanie zapytania GET na adres: $baseUrl/todos", name: "TaskApiService");

    final response = await http.get(
      Uri.parse("$baseUrl/todos"),
    );

    log("Otrzymano kod odpowiedzi HTTP: ${response.statusCode}", name: "TaskApiService");

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);
      final List todos = data["todos"];

      log("Pomyślnie pobrano ${todos.length} zadań", name: "TaskApiService");

      final random = Random();
      final priorities = ["niski", "średni", "wysoki"];

      return todos.map((todo) {
        return Task(
          id: todo["id"],
          title: todo["todo"],
          deadline: "do ${8 + random.nextInt(12)}:00",
          priority: priorities[random.nextInt(priorities.length)],
          done: todo["completed"],
        );
      }).toList();
    } else {
      log("Nie udało się pobrać zadań", name: "TaskApiService", error: "Status odpowiedzi: ${response.statusCode}");
      throw Exception("Błąd pobierania danych");
    }
  }
}
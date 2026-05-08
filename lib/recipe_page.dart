import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RecipePage extends StatelessWidget {
  const RecipePage({super.key});

  Future<List<dynamic>> fetchRecipes() async {

    final response = await http.get(
      Uri.parse(
        'https://69fddc7030ad0a6fd1c19806.mockapi.io/recipes',
      ),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal mengambil data");
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.orange.shade50,

      appBar: AppBar(
        title: const Text("Daftar Resep"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),

      body: FutureBuilder<List<dynamic>>(

        future: fetchRecipes(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {

            return Center(
              child: Text(
                "Error: ${snapshot.error}",
              ),
            );
          }

          final data = snapshot.data ?? [];

          return ListView.builder(

            padding: const EdgeInsets.all(15),

            itemCount: data.length,

            itemBuilder: (context, index) {

              return GestureDetector(

                onTap: () {

                  ScaffoldMessenger.of(context)
                      .showSnackBar(

                    SnackBar(
                      content: Text(
                        data[index]['name'] ?? '',
                      ),
                    ),
                  );
                },

                child: Container(

                  margin: const EdgeInsets.only(bottom: 15),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 5,
                        offset: const Offset(2, 3),
                      )
                    ],
                  ),

                  child: ListTile(

                    leading: CircleAvatar(
                      backgroundColor: Colors.orange,
                      child: Text(
                        data[index]['name'][0],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    title: Text(
                      data[index]['name'] ?? '',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),

                    subtitle: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        const SizedBox(height: 5),

                        Text(
                          data[index]['description'] ?? '',
                        ),

                        const SizedBox(height: 8),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),

                          decoration: BoxDecoration(
                            color: Colors.orange.shade100,
                            borderRadius:
                                BorderRadius.circular(10),
                          ),

                          child: Text(
                            data[index]['category'] ?? '',
                            style: const TextStyle(
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
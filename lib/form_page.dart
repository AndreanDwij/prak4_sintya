import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final descController = TextEditingController();
  final categoryController = TextEditingController();

  Future<void> addRecipe() async {

    final response = await http.post(

      Uri.parse(
        'https://69fddc7030ad0a6fd1c19806.mockapi.io/recipes',
      ),

      headers: {
        "Content-Type": "application/json",
      },

      body: jsonEncode({

        "name": nameController.text,
        "description": descController.text,
        "category": categoryController.text,

      }),
    );

    if (response.statusCode == 201) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Data berhasil ditambahkan"),
        ),
      );

      nameController.clear();
      descController.clear();
      categoryController.clear();

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Gagal menambahkan data"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Form Resep"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(

          key: _formKey,

          child: Column(
            children: [

              TextFormField(
                controller: nameController,

                decoration: const InputDecoration(
                  labelText: "Nama Makanan",
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Tidak boleh kosong";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: descController,

                decoration: const InputDecoration(
                  labelText: "Deskripsi",
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Tidak boleh kosong";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: categoryController,

                decoration: const InputDecoration(
                  labelText: "Kategori",
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Tidak boleh kosong";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(

                onPressed: () {

                  if (_formKey.currentState!.validate()) {

                    addRecipe();
                  }
                },

                child: const Text("Submit"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
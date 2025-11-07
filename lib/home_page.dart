import 'package:flutter/material.dart';
import 'package:learning_dio/detail_page.dart';
import 'api_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final api = ApiService();
  List characters = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadCharacters();
  }

  Future<void> loadCharacters() async {
    final result = await api.getCharacters();
    setState(() {
      characters = result;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 2, 12, 30),
      appBar: AppBar(
        backgroundColor:  Colors.lightBlue,
        title: const Text('Rick and Morty API', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: characters.length,

              itemBuilder: (context, index) {
                final c = characters[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(c['image']),
                    ),
                    title: Text(c['name']),
                    subtitle: Text('Статус: ${c['status']}'),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (context) => DetailPage(character: c),));
                    },
                  ),
                );
              },
            ),
    );
  }
}

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:primeiro_app/models/tarefa_model.dart';
import 'package:primeiro_app/widgets/subtitulo_widget.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title, required this.subtitulo});

  final String title;
  final String subtitulo;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Tarefa> tarefas = [];

  late TextEditingController controllerDescricao;
  late TextEditingController controllerTitulo;

bool isLoading = true;


  @override
  void initState() {
    controllerDescricao = TextEditingController();
    controllerTitulo = TextEditingController();
    _getTarefas();
    super.initState();
  }

  Future<void> _getTarefas() async {
    setState(() {
      isLoading = false;
    });
     var dio = Dio(
      BaseOptions(
        connectTimeout: Duration(seconds: 30),
        baseUrl: 'https://6912663b52a60f10c8218a09.mockapi.io/API/V1',
      ),
    );
    var response = await dio.get('/tarefa');

    var listData = response.data;
    
    for (var data in listData){
      var tarefa = Tarefa(descricao: data['descricao'],
       titulo: data['titulo']);

      tarefas.add(tarefa);


    }

    setState(() { });
  }

  @override
  void dispose() {
    controllerDescricao.dispose();
    controllerTitulo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Row(
          children: [
            Text(widget.title),
            SizedBox(width: 8),
            SubtituloWidget(label: widget.subtitulo),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: controllerTitulo,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Digite um titulo para a Tarefa',
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: controllerDescricao,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Digite uma Tarefa',
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tarefas.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.task),
                  title: Text(tarefas[index].descricao),
                  subtitle: Text(tarefas[index].descricao),
                  trailing: Icon(Icons.arrow_right_alt_outlined),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _adicionarTarefa,
        child: Icon(Icons.add),
      ),
    );
  }

  void _adicionarTarefa() {
    var tituloTarefa = controllerTitulo.text;
    var descricaoDigitada = controllerDescricao.text;
    if (tituloTarefa.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Por favor, digite uma tarefa válida.')),
      );
      return;
    }

    if (descricaoDigitada.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Por favor, digite uma tarefa válida.')),
      );
      var tarefa = Tarefa(descricao: descricaoDigitada, titulo: tituloTarefa);
      setState(() {
        tarefas.add(tarefa);
      });
      controllerDescricao.clear();
      controllerTitulo.clear();
    }
  }
}

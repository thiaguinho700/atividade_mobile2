import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(TelaHome());
}

class TelaHome extends StatelessWidget {
  const TelaHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aula 03 App Sharedpreferences',
      home: TelaApp(),

      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
    );
  }
}

class TelaApp extends StatefulWidget {
  const TelaApp({super.key});

  @override
  State<TelaApp> createState() => _TelaAppState();
}

class _TelaAppState extends State<TelaApp> {
  final _ctrlNome = TextEditingController();
  final _ctrlIdade = TextEditingController();
  final _ctrlEndereco = TextEditingController();
  final _ctrlRG = TextEditingController();

  String _nomeSalvo = "";
  String _idadeSalvo = "";
  String _enderecoSalvo = "";
  String _rgSalvo = "";

  static const String _kUsernames = 'usernames';
  static const String _kIdades = 'idades';
  static const String _kEnderecos = 'enderecos';
  static const String _kRG2 = 'RGs';

  bool _existeUsername = false;
  // Cria uma lista para armazenar os nomes
  List<String> _nomes = [];
  List<String> _idades = [];
  List<String> _enderecos = [];
  List<String> _RGs = [];
  @override
  void initState() {
    super.initState();
    _carregarNome();
    _carregarIdade();
    _carregarEndereco();
    _carregarRG();
  }

  @override
  // Função monitorar o texteditcontroller
  void dispose() {
    _ctrlNome.dispose();
    _ctrlIdade.dispose();
    _ctrlEndereco.dispose();
    _ctrlRG.dispose();
    super.dispose();
  }

  // Função para salvar o nome
  Future<void> _salvarNome() async {
    // Faz a leitura do Sharedpreferences
    final prefs = await SharedPreferences.getInstance();
    final nome = _ctrlNome.text.trim(); // trim remove os espaços em branco
    final atuais = prefs.getStringList(_kUsernames) ?? [];
    if (atuais.contains(nome)) {
      _snack('Esse nome ja esta na lista');
      return;
    }
    atuais.add(nome); // atualiza a lista de nomes
    await prefs.setStringList(_kUsernames, atuais); // salva a informaçao
    setState(() => _nomes = List<String>.from(atuais));
    _ctrlNome.clear(); // limpa o campo texto

    _snack('Nome salvo com sucesso  !');
  }
  // Função para carregar o nome no aplicativo

  // Função para salvar o nome
  Future<void> _salvarIdade() async {
    // Faz a leitura do Sharedpreferences
    final prefs = await SharedPreferences.getInstance();
    final idade = _ctrlIdade.text.trim(); // trim remove os espaços em branco
    final atuais = prefs.getStringList(_kIdades) ?? [];
    if (atuais.contains(idade)) {
      _snack('Esse idade ja esta na lista');
      return;
    }
    atuais.add(idade); // atualiza a lista de nomes
    await prefs.setStringList(_kIdades, atuais); // salva a informaçao
    setState(() => _idades = List<String>.from(atuais));
    _ctrlIdade.clear(); // limpa o campo texto

    _snack('Idade salvo com sucesso  !');
  }
  // Função para carregar o nome no aplicativo

  // Função para salvar o nome
  Future<void> _salvarEndereco() async {
    // Faz a leitura do Sharedpreferences
    final prefs = await SharedPreferences.getInstance();
    final endereco =
        _ctrlEndereco.text.trim(); // trim remove os espaços em branco
    final atuais = prefs.getStringList(_kEnderecos) ?? [];
    if (atuais.contains(endereco)) {
      _snack('Esse endereco ja esta na lista');
      return;
    }
    atuais.add(endereco); // atualiza a lista de nomes
    await prefs.setStringList(_kEnderecos, atuais); // salva a informaçao
    setState(() => _enderecos = List<String>.from(atuais));
    _ctrlEndereco.clear(); // limpa o campo texto

    _snack('Endereço salvo com sucesso  !');
  }
  // Função para carregar o nome no aplicativo

  // Função para salvar o nome
  Future<void> _salvarRG() async {
    // Faz a leitura do Sharedpreferences
    final prefs = await SharedPreferences.getInstance();
    final rg = _ctrlRG.text.trim(); // trim remove os espaços em branco
    final atuais = prefs.getStringList(_kRG2) ?? [];
    if (atuais.contains(rg)) {
      _snack('Esse rg ja esta na lista');
      return;
    }
    atuais.add(rg); // atualiza a lista de nomes
    await prefs.setStringList(_kRG2, atuais); // salva a informaçao
    setState(() => _RGs = List<String>.from(atuais));
    _ctrlRG.clear(); // limpa o campo texto

    _snack('RG salvo com sucesso  !');
  }
  // Função para carregar o nome no aplicativo

  Future<void> _carregarNome() async {
    // realiza a leitura do que está armazenado
    final prefs = await SharedPreferences.getInstance();
    setState(() => _nomes = prefs.getStringList(_kUsernames) ?? []);
  }

  Future<void> _carregarIdade() async {
    // realiza a leitura do que está armazenado
    final prefs = await SharedPreferences.getInstance();
    setState(() => _idades = prefs.getStringList(_kIdades) ?? []);
  }

  Future<void> _carregarEndereco() async {
    // realiza a leitura do que está armazenado
    final prefs = await SharedPreferences.getInstance();
    setState(() => _enderecos = prefs.getStringList(_kEnderecos) ?? []);
  }

  Future<void> _carregarRG() async {
    // realiza a leitura do que está armazenado
    final prefs = await SharedPreferences.getInstance();
    setState(() => _RGs = prefs.getStringList(_kRG2) ?? []);
  }

  // Função para remover um nome
  Future<void> _removerNome(String nome) async {
    final prefs = await SharedPreferences.getInstance();
    final atuais = prefs.getStringList(_kUsernames) ?? [];
    atuais.remove(nome);
    await prefs.setStringList(_kUsernames, atuais);
    setState(() => _nomes = List<String>.from(atuais));
    _snack('Removido $nome');
  }

  Future<void> _limparTudo() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kUsernames);
    await prefs.remove(_kEnderecos);
    await prefs.remove(_kIdades);
    await prefs.remove(_kRG2);
    setState(() {
      _nomes = [];
      _idades = [];
      _enderecos = [];
      _RGs = [];
    });
  }

  // Cria a função da snack
  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('App aula 03 - SharedPreferences'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Digite um nome e salve localmente com SharedPreferences',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 12),
            TextField(
              controller: _ctrlNome,
              decoration: InputDecoration(
                labelText: 'Nome',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.done,
              // salva o nome no shared preferences
              onSubmitted: (_) => _salvarNome(),
            ),
            TextField(
              controller: _ctrlIdade,
              decoration: InputDecoration(
                labelText: 'Idade',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.done,
              // salva o nome no shared preferences
              onSubmitted: (_) => _salvarIdade(),
            ),
            TextField(
              controller: _ctrlEndereco,
              decoration: InputDecoration(
                labelText: 'Endereço',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.done,
              // salva o nome no shared preferences
              onSubmitted: (_) => _salvarEndereco(),
            ),
            TextField(
              controller: _ctrlRG,
              decoration: InputDecoration(
                labelText: 'RG',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.done,
              // salva o nome no shared preferences
              onSubmitted: (_) => _salvarIdade(),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      _salvarNome();
                      _salvarEndereco();
                      _salvarIdade();
                      _salvarRG();
                    },
                    icon: Icon(Icons.save),
                    label: Text('Salvar'),
                  ),
                ),
                SizedBox(height: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _carregarNome,
                    icon: Icon(Icons.refresh),
                    label: Text('Carregar'),
                  ),
                ),
                SizedBox(height: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      if (_nomes.isNotEmpty ||
                          _idades.isNotEmpty ||
                          _enderecos.isNotEmpty ||
                          _RGs.isNotEmpty) {
                        setState(() {
                          _nomes.clear();
                          _idades.clear();
                          _enderecos.clear();
                          _RGs.clear();
                        });
                      }
                    },
                    icon: Icon(Icons.delete),
                    label: Text('Remover'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child:
                        _nomes.isEmpty
                            ? const Center(child: Text('Sem nomes salvos'))
                            : ListView.separated(
                              itemCount: _nomes.length,
                              separatorBuilder:
                                  (_, __) => const Divider(height: 1),
                              itemBuilder: (context, i) {
                                final nome = _nomes[i];
                                return Dismissible(
                                  key: ValueKey(nome),
                                  background: Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Icon(Icons.delete),
                                  ),
                                  secondaryBackground: Container(
                                    alignment: Alignment.centerRight,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Icon(Icons.delete),
                                  ),
                                  onDismissed: (__) => _removerNome(nome),
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      child: Text(
                                        nome.isNotEmpty
                                            ? nome[0].toUpperCase()
                                            : '?',
                                      ),
                                    ),
                                    title: Text(nome),
                                    trailing: IconButton(
                                      onPressed: () => _removerNome(nome),
                                      icon: Icon(Icons.delete),
                                    ),
                                  ),
                                );
                              },
                            ),
                  ),
                  Expanded(
                    child:
                        _idades.isEmpty
                            ? const Center(child: Text('Sem idades salvos'))
                            : ListView.separated(
                              itemCount: _idades.length,
                              separatorBuilder:
                                  (_, __) => const Divider(height: 1),
                              itemBuilder: (context, i) {
                                final nome = _idades[i];
                                return Dismissible(
                                  key: ValueKey(nome),
                                  background: Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Icon(Icons.delete),
                                  ),
                                  secondaryBackground: Container(
                                    alignment: Alignment.centerRight,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Icon(Icons.delete),
                                  ),
                                  onDismissed: (__) => _removerNome(nome),
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      child: Text(
                                        nome.isNotEmpty
                                            ? nome[0].toUpperCase()
                                            : '?',
                                      ),
                                    ),
                                    title: Text(nome),
                                    trailing: IconButton(
                                      onPressed: () => _removerNome(nome),
                                      icon: Icon(Icons.delete),
                                    ),
                                  ),
                                );
                              },
                            ),
                  ),
                  Expanded(
                    child:
                        _enderecos.isEmpty
                            ? const Center(child: Text('Sem endereços salvos'))
                            : ListView.separated(
                              itemCount: _enderecos.length,
                              separatorBuilder:
                                  (_, __) => const Divider(height: 1),
                              itemBuilder: (context, i) {
                                final nome = _enderecos[i];
                                return Dismissible(
                                  key: ValueKey(nome),
                                  background: Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Icon(Icons.delete),
                                  ),
                                  secondaryBackground: Container(
                                    alignment: Alignment.centerRight,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Icon(Icons.delete),
                                  ),
                                  onDismissed: (__) => _removerNome(nome),
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      child: Text(
                                        nome.isNotEmpty
                                            ? nome[0].toUpperCase()
                                            : '?',
                                      ),
                                    ),
                                    title: Text(nome),
                                    trailing: IconButton(
                                      onPressed: () => _removerNome(nome),
                                      icon: Icon(Icons.delete),
                                    ),
                                  ),
                                );
                              },
                            ),
                  ),
                  Expanded(
                    child:
                        _RGs.isEmpty
                            ? const Center(child: Text('Sem RG salvos'))
                            : ListView.separated(
                              itemCount: _idades.length,
                              separatorBuilder:
                                  (_, __) => const Divider(height: 1),
                              itemBuilder: (context, i) {
                                final nome = _idades[i];
                                return Dismissible(
                                  key: ValueKey(nome),
                                  background: Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Icon(Icons.delete),
                                  ),
                                  secondaryBackground: Container(
                                    alignment: Alignment.centerRight,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Icon(Icons.delete),
                                  ),
                                  onDismissed: (__) => _removerNome(nome),
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      child: Text(
                                        nome.isNotEmpty
                                            ? nome[0].toUpperCase()
                                            : '?',
                                      ),
                                    ),
                                    title: Text(nome),
                                    trailing: IconButton(
                                      onPressed: () => _removerNome(nome),
                                      icon: Icon(Icons.delete),
                                    ),
                                  ),
                                );
                              },
                            ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Text('Total: ${_nomes.length}'),
            ),
          ],
        ),
      ),
    );
  }
}

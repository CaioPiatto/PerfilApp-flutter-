import 'package:flutter/material.dart';

void main() {
  runApp(const PerfilApp());
}

class PerfilApp extends StatelessWidget {
  const PerfilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Perfil App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _nomeController = TextEditingController();
  String _perfilSelecionado = "Aluno";

  bool _interesseFlutter = false;
  bool _interesseAndroid = false;
  bool _interesseIos = false;

  double _nivelExperiencia = 8.0;
  bool _notificacoesAtivadas = true;
  bool _mostrarResumo = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const PerfilAvatar(),
              const SizedBox(height: 24),

              _mostrarResumo ? _buildResumo() : _buildFormulario(),
            ],
          ),
        ),
      ),
    );
  }

  // Widget do Formulário
  Widget _buildFormulario() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Nome:",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _nomeController,
          decoration: InputDecoration(
            hintText: "Digite seu nome",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        const SizedBox(height: 20),

        const Text(
          "Perfil:",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Row(
          children: [
            Radio<String>(
              value: "Aluno",
              groupValue: _perfilSelecionado,
              onChanged: (val) => setState(() => _perfilSelecionado = val!),
            ),
            const Text("Aluno"),
            const SizedBox(width: 16),
            Radio<String>(
              value: "Professor",
              groupValue: _perfilSelecionado,
              onChanged: (val) => setState(() => _perfilSelecionado = val!),
            ),
            const Text("Professor"),
          ],
        ),
        const SizedBox(height: 16),

        const Text(
          "Interesses:",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        _interesseItem(
          "Flutter",
          _interesseFlutter,
          (val) => setState(() => _interesseFlutter = val!),
        ),
        _interesseItem(
          "Android",
          _interesseAndroid,
          (val) => setState(() => _interesseAndroid = val!),
        ),
        _interesseItem(
          "iOS",
          _interesseIos,
          (val) => setState(() => _interesseIos = val!),
        ),

        const SizedBox(height: 16),
        Text(
          "Nível de experiência: ${_nivelExperiencia.toInt()}",
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Slider(
          value: _nivelExperiencia,
          min: 0,
          max: 10,
          divisions: 10,
          onChanged: (val) => setState(() => _nivelExperiencia = val),
        ),

        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Permitir notificação", style: TextStyle(fontSize: 16)),
            Switch(
              value: _notificacoesAtivadas,
              onChanged: (val) => setState(() => _notificacoesAtivadas = val),
            ),
          ],
        ),
        const SizedBox(height: 24),

        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: () => setState(() => _mostrarResumo = true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              shape: RoundedCornerShape(
                14,
              ),
            ),
            child: const Text(
              "SALVAR",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResumo() {
    List<String> interesses = [];
    if (_interesseFlutter) interesses.add("Flutter");
    if (_interesseAndroid) interesses.add("Android");
    if (_interesseIos) interesses.add("iOS");

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Resumo do Perfil",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Divider(),
        const SizedBox(height: 16),
        _resumoItem(
          "Nome",
          _nomeController.text.isEmpty ? "Não informado" : _nomeController.text,
        ),
        _resumoItem("Perfil", _perfilSelecionado),
        _resumoItem(
          "Interesses",
          interesses.isEmpty ? "Nenhum" : interesses.join(", "),
        ),
        _resumoItem("Experiência", _nivelExperiencia.toInt().toString()),
        _resumoItem(
          "Notificações",
          _notificacoesAtivadas ? "Ativadas" : "Desativadas",
        ),
        const SizedBox(height: 28),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton(
            onPressed: () => setState(() => _mostrarResumo = false),
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              "EDITAR",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  Widget _interesseItem(String label, bool value, Function(bool?) onChanged) {
    return InkWell(
      onTap: () => onChanged(!value),
      child: Row(
        children: [
          Checkbox(value: value, onChanged: onChanged),
          Text(label),
        ],
      ),
    );
  }

  Widget _resumoItem(String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 18, color: Colors.black),
          children: [
            TextSpan(text: "$title: "),
            TextSpan(
              text: description,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class PerfilAvatar extends StatelessWidget {
  const PerfilAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 110,
        height: 110,
        decoration: const BoxDecoration(
          color: Color(0xFFE3F2FD),
          shape: BoxShape.circle,
        ),
        child: ClipOval(
          child: Image.network(
            'assets/images/images.webp',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.person, size: 50),
          ),
        ),
      ),
    );
  }
}

RoundedRectangleBorder RoundedCornerShape(double radius) {
  return RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));
}

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TMBPage(),
    );
  }
}

class TMBPage extends StatefulWidget {
  const TMBPage({super.key});

  @override
  State<TMBPage> createState() => _TMBPageState();
}

class _TMBPageState extends State<TMBPage> {
  final idadeController = TextEditingController();
  final pesoController = TextEditingController();
  final alturaController = TextEditingController();

  String genero = "Masculino";
  double fatorAtividade = 1.2;
  double resultado = 0;

  void calcular() {
    double idade = double.tryParse(idadeController.text) ?? 0;
    double peso = double.tryParse(pesoController.text) ?? 0;
    double altura = double.tryParse(alturaController.text) ?? 0;

    double tmb;

    if (genero == "Masculino") {
      tmb =
          fatorAtividade * (66 + (13.7 * peso) + (5 * altura) - (6.8 * idade));
    } else {
      tmb =
          fatorAtividade *
          (655 + (9.6 * peso) + (1.8 * altura) - (4.7 * idade));
    }

    setState(() {
      resultado = tmb;
    });
  }

  Widget campo(String label, String hint, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 218, 218, 218),
      appBar: AppBar(
        title: const Text("Calculadora de TMB"),
        actions: const [Icon(Icons.settings)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    campo("Idade", "Ex: 30", idadeController),
                    campo("Peso em kg", "Ex: 75", pesoController),
                    campo("Altura em cm", "Ex: 170", alturaController),

                    const SizedBox(height: 10),

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Selecione o gênero:",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                    Row(
                      children: [
                        Radio(
                          value: "Masculino",
                          groupValue: genero,
                          onChanged: (value) {
                            setState(() => genero = value!);
                          },
                        ),
                        const Text("Masculino"),
                        Radio(
                          value: "Feminino",
                          groupValue: genero,
                          onChanged: (value) {
                            setState(() => genero = value!);
                          },
                        ),
                        const Text("Feminino"),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Nível de atividade física:",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                    DropdownButtonFormField<double>(
                      value: fatorAtividade,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(value: 1.2, child: Text("Sedentário")),
                        DropdownMenuItem(
                          value: 1.375,
                          child: Text("Levemente ativo"),
                        ),
                        DropdownMenuItem(
                          value: 1.55,
                          child: Text("Moderadamente ativo"),
                        ),
                        DropdownMenuItem(
                          value: 1.725,
                          child: Text("Altamente ativo"),
                        ),
                        DropdownMenuItem(
                          value: 1.9,
                          child: Text("Extremamente ativo"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() => fatorAtividade = value!);
                      },
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: calcular,
                        child: const Text("Calcular"),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      "Resultado da TMB:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "${resultado.toStringAsFixed(0)} kcal/dia",
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

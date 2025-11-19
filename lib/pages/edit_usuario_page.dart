import 'package:flutter/material.dart';
import 'package:appfirbase/services/firebase_service.dart';

class EditUsuario extends StatefulWidget {
  const EditUsuario({super.key});

  @override
  State<EditUsuario> createState() => _EditUsuarioState();
}

class _EditUsuarioState extends State<EditUsuario> {
  TextEditingController nombreController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController nocuentaController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    nombreController.text = args['nombre'];
    emailController.text = args['email'];
    nocuentaController.text = args['nocuenta'];
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(title: const Text('Editar Usuario')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration: const InputDecoration(labelText: 'Nombre'),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: nocuentaController,
              decoration: const InputDecoration(labelText: 'No. Cuenta'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await editUsuario(
                  args['uid'],
                  nombreController.text,
                  emailController.text,
                  nocuentaController.text,
                );

                Navigator.pop(context); // Regresa al Home
              },
              child: const Text('Guardar Cambios'),
            ),
          ],
        ),
      ),
    );
  }
}
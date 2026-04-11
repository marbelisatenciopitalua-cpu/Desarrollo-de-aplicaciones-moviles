import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const ContadorApp());
}

class ContadorApp extends StatelessWidget {
  const ContadorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi Contador',
      home: const InicioContador(),
    );
  }
}

class InicioContador extends StatefulWidget {
  const InicioContador({super.key});

  @override
  State<InicioContador> createState() => _InicioContadorState();
}

class _InicioContadorState extends State<InicioContador> {
  int numero = 0;

  void aumentar() {
    setState(() {
      numero = numero + 1;
    });
  }

  void disminuir() {
    if (numero > 0) {
      setState(() {
        numero = numero - 1;
      });
    }
  }

  void limpiarContador() {
    setState(() {
      numero = 0;
    });
  }

  void cerrarApp() {
    SystemNavigator.pop();
  }

  String obtenerTexto() {
    if (numero == 0 || numero == 1) {
      return 'Click';
    }
    return 'Clicks';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: const Text('Mi Contador'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Contador de pulsaciones',
              style: TextStyle(
                fontSize: 26,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              '$numero ${obtenerTexto()}',
              style: const TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _CustomButton(
            icono: Icons.exposure_plus_1,
            accion: aumentar,
          ),
          const SizedBox(height: 12),
          _CustomButton(
            icono: Icons.exposure_minus_1,
            accion: disminuir,
          ),
          const SizedBox(height: 12),
          _CustomButton(
            icono: Icons.restore,
            accion: limpiarContador,
          ),
          const SizedBox(height: 12),
          _CustomButton(
            icono: Icons.close,
            accion: cerrarApp,
          ),
        ],
      ),
    );
  }
}

class _CustomButton extends StatelessWidget {
  final IconData icono;
  final VoidCallback accion;

  const _CustomButton({
    required this.icono,
    required this.accion,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: accion,
      child: Icon(icono),
    );
  }
}
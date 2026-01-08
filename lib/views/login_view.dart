import 'package:flutter/material.dart';
import 'home_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController cedulaController = TextEditingController();
  final TextEditingController correoController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // VALIDACIÓN CÉDULA ECUATORIANA 
  bool validarCedula(String cedula) {

    // Longitud
    if (cedula.length != 10) return false;

    final List<int> digitos = cedula.split('').map(int.parse).toList();

    // Provincia 
    int provincia = int.parse(cedula.substring(0, 2));
    if (!((provincia >= 1 && provincia <= 24) || provincia == 30)) {
      return false;
    }

    // Tercer dígito < 6
    if (digitos[2] >= 6) return false;

    // Algoritmo Módulo 10
    int suma = 0;

    for (int i = 0; i < 9; i++) {
      if (i % 2 == 0) {
        int resultado = digitos[i] * 2;
        if (resultado > 9) resultado -= 9;
        suma += resultado;
      } else {
        suma += digitos[i];
      }
    }

    int siguienteMultiplo10 = ((suma + 9) ~/ 10) * 10;
    int digitoVerificador = siguienteMultiplo10 - suma;

    if (digitoVerificador == 10) digitoVerificador = 0;

    return digitoVerificador == digitos[9];
  }

  // VALIDACIÓN CORREO 
  bool validarCorreo(String correo) {
    final RegExp regex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return regex.hasMatch(correo);
  }

  // VALIDACIÓN CONTRASEÑA 
  bool validarPassword(String password) {
    final RegExp mayuscula = RegExp(r'[A-Z]');
    final RegExp numero = RegExp(r'[0-9]');
    final RegExp especial = RegExp(r'[!@#$%^&*(),.?":{}|<>]');
    final bool sinEspacios = !password.contains(' ');
    final bool contienePucetec =
        password.toLowerCase().contains('pucetec');

    return mayuscula.hasMatch(password) &&
        numero.hasMatch(password) &&
        especial.hasMatch(password) &&
        sinEspacios &&
        contienePucetec;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // CÉDULA 
              TextFormField(
                controller: cedulaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Cédula',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese la cédula';
                  }
                  if (!validarCedula(value)) {
                    return 'Cédula inválida';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // CORREO 
              TextFormField(
                controller: correoController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Correo electrónico',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese el correo electrónico';
                  }
                  if (!validarCorreo(value)) {
                    return 'Correo electrónico inválido';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // CONTRASEÑA 
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Contraseña',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese la contraseña';
                  }
                  if (!validarPassword(value)) {
                    return 'Debe tener mayúscula, número, carácter especial y "pucetec"';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              // BOTÓN
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeView(),
                      ),
                    );
                  }
                },
                child: const Text('Ingresar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

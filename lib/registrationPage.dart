import 'package:flutter/material.dart';
import 'package:flutter_application_7/ResultPage.dart';

class RegistrationPage extends StatefulWidget {
  @override
  State<RegistrationPage> createState() => RegistrationPageState();
}

class RegistrationPageState extends State<RegistrationPage> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final surnameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final loginController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    surnameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    loginController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }

  void submitForm() {
    if (formKey.currentState!.validate()) {
      showDialog(
        context: context,

        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Подтверждение'),
            content: Text('Все данные верны?'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Отмена'),
              ),
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Успешно зарегистрирован')),
                  );
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ResultPage(
                        name: nameController.text,
                        surname: surnameController.text,
                        phone: phoneController.text,
                        email: emailController.text,
                        login: loginController.text,
                      ),
                    ),
                  );
                },
                child: Text('ОК'),
              ),
            ],
          );
        },
      );
     
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Регистрация пользователя')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: formKey,

          child: Column(
            children: [
              buildTextField(
                controller: nameController,
                label: 'Имя',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите имя';
                  }
                  if (!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)) {
                    return 'Только буквы';
                  }
                  return null;
                },
              ),

              buildTextField(
                controller: surnameController,
                label: 'Фамилия',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите фамилию';
                  }
                  if (!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)) {
                    return 'Только буквы';
                  }
                  return null;
                },
              ),

              buildTextField(
                controller: phoneController,
                label: 'Телефон',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите номер телефона';
                  }
                  if (!RegExp(
                    r'^((\+996)[\- ]?)?\(?\d{3,5}\)?[\- ]?\d{1}[\- ]?\d{1}[\- ]?\d{1}[\- ]?\d{1}[\- ]?\d{1}(([\- ]?\d{1})?[\- ]?\d{1})?$',
                  ).hasMatch(value)) {
                    return 'Только цифры';
                  }
                  return null;
                },
              ),

              buildTextField(
                controller: emailController,
                label: 'Email',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите ваш email';
                  }
                  if (!RegExp(
                    r'[a-zA-Z0-9._-]+@[a-zA-Z0-9._-]+\.[a-zA-Z0-9_-]+',
                  ).hasMatch(value)) {
                    return 'Неверный формат email';
                  }
                  return null;
                },
              ),

              buildTextField(
                controller: loginController,
                label: 'Логин',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите Логин';
                  }
                  if (!RegExp(
                    r"^[a-zA-Z0-9]([._-]|[a-zA-Z0-9]){1,18}[a-zA-Z0-9]$",
                  ).hasMatch(value)) {
                    return 'Буквы и смволы';
                  }
                  return null;
                },
              ),

              buildTextField(
                controller: passwordController,
                label: 'Пароль',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите пароль';
                  }
                  if (!RegExp(r"^.*(?=.{9,}).*$").hasMatch(value)) {
                    return 'Придумайте пароль посложнее';
                  }
                  return null;
                },
              ),

              buildTextField(
                controller: confirmPasswordController,
                label: 'Повтор пароля',
                validator: (value) {
                  if (value != passwordController.text) {
                    return 'Пароли не совпадают';
                  }
                  if (confirmPasswordController.text.isEmpty) {
                    return 'Повторите первый пароль';
                  }
                  return null;
                },
              ),

              SizedBox(height: 16),

              ElevatedButton(
                onPressed: () => submitForm(),
                child: Text('Зарегистрироваться'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(),
        ),
        validator: validator,
      ),
    );
  }
}

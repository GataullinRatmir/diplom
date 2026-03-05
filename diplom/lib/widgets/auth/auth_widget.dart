import 'package:diplom/Theme/app_button_style.dart';
import 'package:diplom/Theme/app_text_style.dart';
import 'package:flutter/material.dart';

class AuthWidget extends StatefulWidget {
  const AuthWidget({super.key});

  @override
  State<AuthWidget> createState() => _AuthWidgetState();
}

class _AuthWidgetState extends State<AuthWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Войдите в приложение'),
      ),
      body: _HeaderAuthWidget(),
    );
  }
}

class _HeaderAuthWidget extends StatelessWidget {
  const _HeaderAuthWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children:[ Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 25,),
            _FormAuthWidget(),
            SizedBox(height: 25,),
            Text(
              'Необходимо ввести логин и пароль для входа в систему.\nВаши данные хранятся локально, они не будут отправляться на сервер.\nЗарегистрируйтесь, если входите в систему в первый раз.',
              style: AppTextStyle.authTextStyle,),
            TextButton(
              style: ApppButtonStyle.linkButtonStyle,
              onPressed: (){},
              child: Text('Регистрация'),),
          ],
        ),
      ),
      ]
    );
  }
}
//Зарегистрируйтесь, если входите в систему в первый раз.'
class _FormAuthWidget extends StatefulWidget {
  const _FormAuthWidget({super.key});

  @override
  State<_FormAuthWidget> createState() => __FormAuthWidgetState();
}

class __FormAuthWidgetState extends State<_FormAuthWidget> {
  final _loginTextController = TextEditingController();
  final _passwordTextController = TextEditingController();
  String? errorText = null;
  void _auth() {
    final login = _loginTextController.text;
    final password = _passwordTextController.text;
    if (login == 'admin' && password == 'admin') {
      Navigator.of(context).pushNamed('/main_screen');
    }
    else {
      errorText = 'Неверное имя или пароль';
    }
    setState(() {});
  }
  void _resetPassword() {

  }
  void _resetLogin() {

  }
  @override
  Widget build(BuildContext context) {
    final textFieldLogindDecorator = const InputDecoration(
      hintText: 'Введите пользовательское имя',
      isCollapsed: true,
      contentPadding: EdgeInsetsGeometry.symmetric(
        horizontal: 10.0,
        vertical: 10.0,
      ),      
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.blue,
      ),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.blue,
        ),
      ),
      border: OutlineInputBorder(),
    );

    final textFieldPasswordDecorator = const InputDecoration(
      hintText: 'Введите пароль',
      isCollapsed: true,
      contentPadding: EdgeInsetsGeometry.symmetric(
        horizontal: 10.0,
        vertical: 10.0,
      ),      
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.blue,
      ),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.blue,
        ),
      ),
      border: OutlineInputBorder(),
    );

    final errorText = this.errorText;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (errorText != null) ...[
          Text(
            errorText,
            style: AppTextStyle.authTextErrorStyle),
          SizedBox(height: 20.0,)
        ],
        Text(
          'Имя пользователя',
          style: AppTextStyle.authTextStyle,),
        TextField(

          controller: _loginTextController,
          cursorColor: Colors.blue,
          decoration: textFieldLogindDecorator,
        ),
        SizedBox(height: 20,),
        Text(
          'Пароль',
          style: AppTextStyle.authTextStyle,
        ),
        TextField(
          autofillHints: null, 
          enableIMEPersonalizedLearning: false,
          autocorrect: false,
          controller: _passwordTextController,
          obscureText: true,
          enableSuggestions: false, 
          obscuringCharacter: '*',
          cursorColor: Colors.blue,
          decoration: textFieldPasswordDecorator,
        ),
        SizedBox(height: 25,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
              style: ApppButtonStyle.loginButtonStyle,
              onPressed: _auth,
              child: Text(
                'Войти',
                ),
                ),
            //SizedBox(width: 10,),
            TextButton(
              style: ApppButtonStyle.linkButtonStyle,
              onPressed: _resetPassword,
              child: Text(
                'Забыли пароль'
              ),
              ),
            //SizedBox(width: 10,),
            TextButton(
              style: ApppButtonStyle.linkButtonStyle,
              onPressed: _resetLogin,
              child: Text(
                'Забыли логин'
              ),
              ),
              
          ],
        )
      ],
    );
  }
}
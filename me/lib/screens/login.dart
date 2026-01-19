

import 'package:flutter/material.dart';
import 'package:me/models/todo.dart';
import 'Second.dart';
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  
  final _formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();


  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        
      ),
      body: Container(
        padding:EdgeInsets.all(10),
        width: double.infinity,

        margin: EdgeInsets.symmetric(horizontal: 10),
        child: _loginUi(),
      )
      
    );
  }

  Column _loginUi() {
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Login", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: Colors.lightGreen), textAlign: TextAlign.center,),
          _buildInput(),
          ElevatedButton(onPressed: _handleClickLogin, child: Text("submit")),
          ElevatedButton(onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (context) => SecondPage(name: 'test'),
              ),
            );
          }, child: Text("clear"))
       ],
        
      );
  }

  void _handleClickLogin(){
    if(_formKey.currentState!.validate()){
      print('submit success');
      print('username feild : ${usernameController.text})');
      print('password feild : ${passwordController.text})');
    }

  }

  Widget _buildInput() {
    return (
      Form(
        key: _formKey,
        child: Column(
          children: [
             TextFormField(
                  controller: usernameController,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.isEmpty || value.length == 1){
                      return 'Please enter Username';  
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: "Username",
                    border: UnderlineInputBorder(),
                  )
                ),
              
            
            SizedBox(height: 20),
            TextFormField(
              controller: passwordController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value == null || value.isEmpty){
                  return 'Please enter Password';  
                }
                return null;
              },
              decoration: InputDecoration(
                labelText: "Password",
                 border: OutlineInputBorder(),
              ),
            ),
          
          ],
        ),
      )
    );
  }
}


               
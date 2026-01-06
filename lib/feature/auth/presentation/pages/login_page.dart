import 'package:bloc_design/feature/auth/presentation/pages/register_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../injection.dart';
import '../bloc/events/login_event.dart';
import '../bloc/login_bloc.dart';
import '../bloc/states/login_state.dart';
import 'dashboard.dart';

class LoginPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<LoginBloc>(),
      child: Scaffold(
        body: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              // Navigator.pushNamed(context, Dashboard());
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Dashboard()),
              );
            }
          },
          builder: (context, state) {
            return Column(
              children: [

                SizedBox(height: 100,),
                Text("Login Page", style: TextStyle(color: Colors.black),),
                TextField(controller: emailController,
                ),
                TextField(controller: passController, obscureText: true),

                if (state is LoginLoading) CircularProgressIndicator(),

                ElevatedButton(
                  onPressed: () {
                    context.read<LoginBloc>().add(
                      LoginSubmitted(
                        emailController.text.trim(),
                        passController.text.trim(),
                      ),
                    );
                  },
                  child: Text("Login"),
                ),

                ElevatedButton(
                  onPressed:(){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterPage()),
                    );
                    },
                  child: Text("Sign up"),
                ),

                if (state is LoginFailure)
                  Text(state.message, style: TextStyle(color: Colors.red)),
              ],
            );
          },
        ),
      ),
    );
  }
}

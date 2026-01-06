import 'package:bloc_design/feature/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../injection.dart';
import '../bloc/events/register_event.dart';
import '../bloc/register_bloc.dart';
import '../bloc/states/register_state.dart';

class RegisterPage extends StatelessWidget {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<RegisterBloc>(),
      child: Scaffold(
        body: BlocConsumer<RegisterBloc, RegisterState>(
          listener: (context, state) {
            if (state is RegisterSuccess) {
              // Navigator.pushNamed(context, "/login");
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
              );
            }
          },
          builder: (context, state) {
            return Column(
              children: [

                SizedBox(height: 100,),
                Text("Register Page",style: TextStyle(color: Colors.black),),
                TextField(controller: emailCtrl),
                TextField(controller: passCtrl, obscureText: true),

                if (state is RegisterLoading)
                  CircularProgressIndicator(),

                ElevatedButton(
                  onPressed: () {
                    context.read<RegisterBloc>().add(
                      RegisterSubmitted(
                        emailCtrl.text.trim(),
                        passCtrl.text.trim(),
                      ),
                    );
                  },
                  child: Text("Create Account"),
                ),
                ElevatedButton(
                  onPressed:(){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  },
                  child: Text("Login"),
                ),

                if (state is RegisterFailure)
                  Text(state.message, style: TextStyle(color: Colors.red)),
              ],
            );
          },
        ),
      ),
    );
  }
}

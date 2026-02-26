import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment/screens/payment_method.dart';
import 'package:payment/screens/register/cubit/cubit.dart';
import 'package:payment/screens/register/cubit/states.dart';

class RegisterScreen extends StatelessWidget {
  static const String routeName = 'registerScreen';
  var fNameController = TextEditingController();
  var lNameController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
  var amountController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PaymentCubit(),
      child: BlocConsumer<PaymentCubit, PaymentStates>(
        listener: (context, state) {
          if (state is LoadingAuthTokenPaymentState) {
            print('route');
          }
          if (state is SuccessAuthTokenPaymentState) {
            print('hi');
          }
          if(state is SuccessReferenceCodePaymentState){
            Navigator.pushNamed(context, PaymentMethod.routeName);
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: Text('payment')),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Form(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: fNameController,
                        decoration: InputDecoration(
                          hintText: "fname",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.blue,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.blue,
                            ), // BorderSide
                          ),
                        ),
                      ),
                      SizedBox(height: 18),
                      TextFormField(
                        controller: lNameController,
                        decoration: InputDecoration(
                          hintText: "lname",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.blue,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 18),
                      TextFormField(
                        controller: emailController,
                        decoration: InputDecoration(
                          hintText: "email",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.blue,
                            ), // BorderSide
                          ), // OutlineInputBorder
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.blue,
                            ), // BorderSide
                          ),
                        ),
                      ),
                      SizedBox(height: 18),
                      TextFormField(
                        controller: phoneController,
                        decoration: InputDecoration(
                          hintText: "phone",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.blue,
                            ), // BorderSide
                          ), // OutlineInputBorder
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.blue,
                            ), // BorderSide
                          ),
                        ),
                      ),
                      SizedBox(height: 18),
                      TextFormField(
                        controller: amountController,
                        decoration: InputDecoration(
                          hintText: "amount",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.blue,
                            ), // BorderSide
                          ), // OutlineInputBorder
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.blue,
                            ), // BorderSide
                          ),
                        ),
                      ),
                      SizedBox(height: 25),
                      ElevatedButton(
                        onPressed: () {
                          PaymentCubit.get(context).getAuthToken(
                            emailController.text,
                            phoneController.text,
                            fNameController.text,
                            lNameController.text,
                            amountController.text,
                          );
                        },
                        child: Text("Lets go"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

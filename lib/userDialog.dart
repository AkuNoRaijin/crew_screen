import 'package:flutter/material.dart';

class AddUser extends StatefulWidget {
  @override
  State<AddUser> createState() => _AddUserState();
}

class _AddUserState extends State<AddUser> {
  @override
  Widget build(BuildContext context) {

    Widget buildTextfield(String hint, TextEditingController controller ){
      return Container(
        margin: EdgeInsets.all(2),
        child: TextField(
          decoration: InputDecoration(
            labelText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(
                color: Colors.black38,
              )
            )
          ),
          controller: controller,
        ),
      );
    }

    var usernameController = TextEditingController();
    var roleController = TextEditingController();
    var birthController = TextEditingController();
    var genderController = TextEditingController();
    
    return Container(
      padding: EdgeInsets.all(8),
      height: 500,
      width: 300,
      child: Column(
        children: [
          SizedBox(height: 12,),
          Text(
            'Aggiungi Membro',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 26,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 24,),
          buildTextfield('Nome e Cognome', usernameController),
          SizedBox(height: 8,),
          buildTextfield('Data di nascita', birthController),
          SizedBox(height: 8,),
          buildTextfield('Sesso', genderController),
          SizedBox(height: 8,),
          buildTextfield('Occupazione', roleController),
          SizedBox(height: 12,),
          ElevatedButton(onPressed: () {},
              child: Text('Aggiungi Membro'),
          ),
        ],
      ),
    );
  }
}

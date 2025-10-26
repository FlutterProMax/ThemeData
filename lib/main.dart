import 'package:flutter/material.dart';


void main(){
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.light,
      primaryColor: Color(0xFF2196F3),
      scaffoldBackgroundColor: Color(0xFFFFFFFF),
      appBarTheme: AppBarTheme(
        backgroundColor: Color(0xFF2196F3),
        foregroundColor: Color(0xFFFFFFFF)
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF2196F3),
          foregroundColor: Color(0xFFFFFFFF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(11)
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: Color(0xFF2196F3),
          side: BorderSide(
            color: Color(0xFF2196F3),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(11)
          ),
        ),
      ),
    ),
    home: Home(),
  ));
}


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  
  bool isObsure = true;
  IconData eye = Icons.visibility_off;

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Blue Login Page"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              decoration: InputDecoration(
                labelText: "Gmail",
                hintText: "Enter your email...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15)
                )
              ),
            ),
            SizedBox(height: 15),
            TextField(
              obscureText: isObsure,
              decoration: InputDecoration(
                labelText: "Password",
                hintText: "Enter your password...",
                suffixIcon: IconButton(
                    onPressed: (){
                      setState(() {
                        if (isObsure == true) {
                          isObsure = false;
                          eye = Icons.visibility;
                        } else {
                          isObsure = true;
                          eye = Icons.visibility_off;
                        }
                      });
                    }, 
                    icon: Icon(eye),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15)
                )
              ),
            ),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 165.0,
                  child: ElevatedButton(
                      onPressed: (){

                      },
                      child: Text("Sign Up!")
                  ),
                ),
                SizedBox(
                  width: 165.0,
                  child: OutlinedButton(
                      onPressed: (){

                      },
                      child: Text("Login!")
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

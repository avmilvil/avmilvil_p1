import 'package:avmilvil_p1/views/main_view.dart';
import 'package:flutter/material.dart';

class ListViewPage extends StatelessWidget{
  const ListViewPage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Mi Perfil', 
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white)
              ),
            Image.asset(
              'assets/logo.png',
              width: 70,
              height: 70,
            ),
          ],
        ),
        backgroundColor: Color.fromARGB(255, 173, 217, 210),
        bottom: PreferredSize(preferredSize: Size.fromHeight(20), child: SizedBox()),
      ),
      body: Center(
        child: Column(
          children: [
            Container(
              width: 160,
              height: 160, 
              margin: EdgeInsets.all(50),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromARGB(255, 173, 217, 210),
              ),  
              child: const Center(
                child: Text("👤", style: TextStyle(fontSize: 80)),
              ),
            ),    
            const SizedBox(height: 10),
            const Text(
              'Bienvenido a tu perfil!',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 27,  
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              'Próximamente estaremos añadiendo más cosas, estate atento.',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 27,  
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            GestureDetector(
              child: Container(
                width: 200,
                height: 50,
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 173, 217, 210),
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    'Sign out',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
              onTap: (){
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => MainView()),
                );
              },
            ),   
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:getwidget/getwidget.dart' as gt;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,

        leading: Icon(Icons.arrow_back),
        title: Align(
          alignment: Alignment.topLeft,
          child: Text("Painel de Controle"),
        ),
        actions: [Icon(Icons.notifications)],
      ),

      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            spacing: 20,
            children: [
              Container(
                child: Row(
                  spacing: 15,
                  children: [
                    gt.GFAvatar(
                      backgroundImage: NetworkImage(
                        "lib/IMG/356307012_bc666226-d3cf-43ef-91dd-47c2b21d3eec.jpg",
                      ),
                      size: 40,
                    ),
                    Column(
                      spacing: 2,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Edilson Cardoso",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                        Text("Edilson Cardoso",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 113, 134, 145)),),
                        Container(
                          padding: EdgeInsets.only(top:4,bottom: 4,left: 8,right: 8),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(73, 198, 198, 199),
                              borderRadius: BorderRadius.circular(10)
                            ),
                            child: Text(
                              
                              "ID: 234523",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 113, 134, 145)),)
                          ),
                        
                      ],
                    )
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(10),
                width: MediaQuery.of(context).size.width,
               
                height: 200,
                decoration: BoxDecoration(
                   color: Colors.white,
                   borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05), // sombra leve
                    blurRadius: 1, // suavidade
                    offset: Offset(0, 1), // deslocamento sutil
                  ),
                ],
                  border: Border.all(width: 1.5,color: const Color.fromARGB(21, 61, 61, 61))
                ),
              
              child: Column(
                spacing: 10,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                        Text("Estado",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                        Text("Última actualização: 2h atrá",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 113, 134, 145)),),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                        Text("60% Pago",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 24, 216, 31)),),
                              Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                              Text("30.000 / 50.000 CFA",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                              Text("Total de Saldo Restante",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 113, 134, 145)),),
                          ],
                        )
                    ],
                  )

                       ,Container(
                        child:  gt.GFProgressBar(
                        margin: EdgeInsets.all(10),
                          percentage: 0.9,
                          backgroundColor : Colors.black26,
                          progressBarColor:const Color.fromARGB(255, 24, 216, 31)
                          
                      ),
                       ),
                      Container(
                        height: 1,
                        color: const Color.fromARGB(43, 158, 158, 158),
                      )
                  ,Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            Text("RESTANTE",style: TextStyle(fontSize: 13,fontWeight: FontWeight.bold,color: const Color.fromARGB(198, 83, 91, 99)),),
                             Text("20.000 CFA",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.red),),
                        ],
                      ),
                      gt.GFButton(
                        onPressed: (){

                      },
                      text: "Ver Palno",
                      textColor: Colors.black,
                      textStyle: TextStyle(fontWeight: FontWeight.bold),
                        color: const Color.fromARGB(66, 223, 223, 223),
                      )
                    ],
                  )
                
                
                ],
              ),
              
              )
              
            ],
          ),
        ),
      ),
    );
  }
}


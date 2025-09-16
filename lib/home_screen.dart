import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget{

  HomeScreen({super.key}){
    //-------------------Constructor ekber e call hobe and eta first call hobe ----
    print("-----------------Constructor called---------------");
  }

  @override
  State<HomeScreen> createState(){
    //-----------------Construct er por create function call hobe eta ekber e call hobe ----------
    print("--------------Create Function called-----------------");
    return HomeScreenState();
  }
}

class HomeScreenState extends State<HomeScreen>{

  //--------------InitState Method ---------------------------------------------
  @override
  void initState(){
    //----------Ui build hower agei call hoy,,,
    //         like data load howya jonno eta use kora hoy ----------

    print(""""---------------initState call before Build method. -------------""");

    super.initState();
  }

  //------------------Build function er modhhe jodi koro ui change kori
  //-----------kisu change hole tarpor kon kaj korte chaile ,,,
  @override
  void didChangeDependencies(){
    print("Some ui change ");

    super.didChangeDependencies();
  }

  int count = 0;

  @override
  Widget build(BuildContext context){
    //-------------Ui Build er jonno call hoy ,,,,hote reload dile aber build method call hobe-
    //-----------ami joto ber hoto reload dibo toto ber build method call hobe -------


    print("------------------Build method called----------------");
    return Scaffold(

      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [

                //---------------Increment or Decrement result ---------------------
                Text("$count",style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),),

                SizedBox(height: 15,),

                //----------------------Increment -------------------
                OutlinedButton(
                    onPressed: (){
                      count++;
                      print("Increment: $count");
                      setState(() {

                      });
                    },
                    child: Text("Increment")
                ),

                SizedBox(height: 10,),
                //---------------------Decrement -----------------------
                OutlinedButton(
                    onPressed: (){
                      count --;
                      print("Decrement: $count");
                      setState(() {

                      });
                    },
                    child: Text("Decrement")
                ),

                //----------------------Stateful life cycle image --------------
                SizedBox(height: 10,),

                Image.network(
                    "https://miro.medium.com/v2/resize:fit:1100/format:webp/1*9kFme2gBIl9HtYFidAZw0w.jpeg"
                )
              ],
            ),
          ),
        ),
      ),
    );
  }


  //---------যখন widget temporarily widget tree থেকে remove হয়।
  //----------navigation er bisoy jemon ek page thake onno page e gele remove hoy jay----
  //------------------Deactivate and dispone methode ekhane call korte hobe-----
  @override
  void deactivate(){
    print("Deactive function ");
    super.deactivate();
  }


  //------------যখন widget permanently destroy হয়,
  //----------------- অর্থাৎ আর কখনো widget tree তে add হবে না।


  @override
  void dispose(){
    print("------------kono kaj delete kora dewya r ki ----------");
    super.dispose();

  }


}


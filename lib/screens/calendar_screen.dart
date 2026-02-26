import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/calendar_controller.dart';

class CalendarScreen extends StatelessWidget {

  final CalendarController controller =
      Get.put(CalendarController());

  final TextEditingController textController =
      TextEditingController();

  CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {

    DateTime today = DateTime.now();

    return Scaffold(

      appBar: AppBar(
        title: Text("Calendario Académico"),
        centerTitle: true,
      ),


      floatingActionButton: FloatingActionButton(

        backgroundColor: Colors.indigo,

        child: Icon(Icons.add,color: Colors.white),

        onPressed: () async {

          DateTime? selectedDate =
          await showDatePicker(

            context: context,

            initialDate: DateTime.now(),

            firstDate: DateTime(2024),

            lastDate: DateTime(2030),

            helpText: "Seleccionar fecha",

            confirmText: "Agregar",

            initialEntryMode:
            DatePickerEntryMode.calendarOnly,

          );



          if(selectedDate != null){

            Get.defaultDialog(

              title: "Nuevo Evento",

              radius: 15,

              content: Column(

                mainAxisSize: MainAxisSize.min,

                children: [

                  Text(

                    "Fecha: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",

                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16
                    ),

                  ),

                  SizedBox(height:10),


                  TextField(

                    controller: textController,

                    decoration: InputDecoration(

                      labelText: "Descripción",

                      border: OutlineInputBorder(

                          borderRadius:
                          BorderRadius.circular(10)

                      ),

                    ),

                  ),

                ],

              ),

              textConfirm: "Agregar",

              confirmTextColor: Colors.white,

              buttonColor: Colors.indigo,

              onConfirm: (){

                // 🚨 NO PERMITIR VACIO
                if(textController.text.trim().isEmpty){

                  Get.snackbar(
                    "Error",
                    "Debe escribir una descripción",
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                    snackPosition: SnackPosition.BOTTOM,
                  );

                  return;
                }


                controller.addEvent(
                    textController.text,
                    selectedDate
                );

                textController.clear();

                Get.back();

              },

            );

          }

        },

      ),



      body: Column(

        children: [

          SizedBox(height:15),


          Text(

            "Hoy: ${today.day}/${today.month}/${today.year}",

            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold
            ),

          ),


          SizedBox(height:15),



          // BOTONES CON COLOR ACTIVO
          Obx(() => Row(

            mainAxisAlignment:
            MainAxisAlignment.spaceEvenly,

            children: [

              ElevatedButton(

                style: ElevatedButton.styleFrom(

                  backgroundColor:
                  controller.filterType.value==0
                      ? Colors.green
                      : Colors.grey,

                ),

                onPressed: (){
                  controller.filterType.value=0;
                },

                child: Text("Historial"),

              ),



              ElevatedButton(

                style: ElevatedButton.styleFrom(

                  backgroundColor:
                  controller.filterType.value==1
                      ? Colors.green
                      : Colors.grey,

                ),

                onPressed: (){
                  controller.filterType.value=1;
                },

                child: Text("Hoy"),

              ),



              ElevatedButton(

                style: ElevatedButton.styleFrom(

                  backgroundColor:
                  controller.filterType.value==2
                      ? Colors.green
                      : Colors.grey,

                ),

                onPressed: (){
                  controller.filterType.value=2;
                },

                child: Text("Próximos"),

              ),

            ],

          )),



          Expanded(

            child: Obx((){

              var list =
              controller.getFilteredEvents();

              return ListView.builder(

                itemCount: list.length,

                itemBuilder: (context,index){

                  var event = list[index];

                  return Card(

                    elevation: 4,

                    shape:
                    RoundedRectangleBorder(

                        borderRadius:
                        BorderRadius.circular(15)

                    ),

                    margin:
                    EdgeInsets.symmetric(
                        horizontal:15,
                        vertical:8
                    ),

                    child: ListTile(

                      leading: Icon(
                          Icons.event,
                          color: Colors.indigo
                      ),


                      title: Text(

                        event.description,

                        style: TextStyle(
                            fontWeight:
                            FontWeight.bold
                        ),

                      ),


                      subtitle: Text(

                          "${event.date.day}/${event.date.month}/${event.date.year}"

                      ),


                      // ❌ SIN BORRAR EN HISTORIAL
                      trailing:

                      controller.filterType.value==0

                          ? null

                          : IconButton(

                        icon: Icon(
                            Icons.delete,
                            color: Colors.red
                        ),

                        onPressed: (){
                          controller.deleteEvent(event);
                        },

                      ),

                    ),

                  );

                },

              );

            }),

          )

        ],

      ),

    );

  }

}
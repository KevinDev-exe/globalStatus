import 'package:get/get.dart';
import '../models/event.dart';

class CalendarController extends GetxController {

  var events = <Event>[].obs;

  // 0 Historial
  // 1 Hoy
  // 2 Próximos
  var filterType = 1.obs;



  void addEvent(String description, DateTime date){

    events.add(
      Event(
        description: description,
        date: date,
      ),
    );

  }



  void deleteEvent(Event event){

    events.remove(event);

  }



  List<Event> getFilteredEvents(){

    DateTime now = DateTime.now();

    DateTime today =
    DateTime(now.year,now.month,now.day);


    List<Event> filtered = [];


    // HISTORIAL
    if(filterType.value == 0){

      filtered = events
          .where((e)=>
      e.date.isBefore(today))
          .toList();

    }


    // HOY
    if(filterType.value == 1){

      filtered = events
          .where((e)=>

      e.date.year==today.year &&
          e.date.month==today.month &&
          e.date.day==today.day

      )
          .toList();

    }


    // PROXIMOS
    if(filterType.value == 2){

      filtered = events
          .where((e)=>
      e.date.isAfter(today))
          .toList();

    }



    filtered.sort(
            (a,b)=> a.date.compareTo(b.date)
    );


    return filtered;

  }

}
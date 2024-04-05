import 'package:get/get.dart';

class ExpenseController extends GetxController{
  RxDouble foodValue = 0.0.obs;
  RxDouble entertainmentValue = 0.0.obs;
  RxDouble stationaryValue = 0.0.obs;
  RxDouble transportValue=0.0.obs;
   void updateFoodValue(double newValue) {
    foodValue.value = newValue;
  }
   void updateEntertainmentValue(double newValue) {
    entertainmentValue.value = newValue;
  }
   void updateStationaryValue(double newValue) {
    stationaryValue.value = newValue;
  }
   void updateTransportValue(double newValue) {
    transportValue.value = newValue;
  }
}
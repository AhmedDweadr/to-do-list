class Updatenotestate {}
class Updatenotesuccessstate extends Updatenotestate {

}
class Updatenotefailurestate extends Updatenotestate {
  final String error;
  Updatenotefailurestate(this.error);
}
class Updatenoteloadingstate extends Updatenotestate {
  
}
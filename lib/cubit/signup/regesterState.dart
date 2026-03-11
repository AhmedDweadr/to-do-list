class Regesterstate {

}

class Regesterinitial extends Regesterstate {}
class Regesterloading extends Regesterstate {}
class Regestersuccess extends Regesterstate {}
class Regesterfailure extends Regesterstate {
  final String error;
  Regesterfailure(this.error);
}
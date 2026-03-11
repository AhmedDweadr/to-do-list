class Signinstate {}
class Signininitial extends Signinstate {}
class Signinloading extends Signinstate {}  
class Signinsuccess extends Signinstate {}
class Signinfailure extends Signinstate {
  final String error;
  Signinfailure(this.error);
}
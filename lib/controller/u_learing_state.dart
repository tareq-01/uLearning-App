class ULearingState {

final bool? onPressed;
final int currentIndex;

ULearingState({this.onPressed,this.currentIndex=0});



ULearingState copyWith({bool?onPressed,int? currentIndex}){
  return ULearingState(

    onPressed: onPressed??this.onPressed,
    currentIndex: currentIndex??this.currentIndex,
  );
}

}
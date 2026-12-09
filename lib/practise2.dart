//wap to calculate the the total trading profit
import 'dart:io';
void main() {
  print("enter the no of trades");
  double trades = double.parse(stdin.readLineSync()!);
  double total_profit = 0;
  double win=0;
  double loss=0;
  double balance=100000;
  double breakeven=0;
  for (int i = 0; i <= trades; i++){
    print("enter the pnl of trade $i");

    double profit = double.parse(stdin.readLineSync()!);

    total_profit = profit + total_profit;

    if (profit >= 0) {
      win++;
    }
    else if (profit <= 0) {
      loss++;
    }
    else {
      breakeven++;
    }
  }
  double winrate=0;

  if(trades>0){
    winrate=win/trades*100;
  }
  print("the total profit is,$total_profit");
  print("the win streak is,$win");
  print("the loss streak  is,$loss");
  print("the breakeven is,$breakeven");
  print("the winrate is,$winrate");


}
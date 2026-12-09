class Trade {

  String instrument;
  String direction;
  double entryPrice;
  double exitPrice;
  double lotSize;

  Trade({
    required this.instrument,
    required this.direction,
    required this.entryPrice,
    required this.exitPrice,
    required this.lotSize
  });

  double calculateProfit() {

    if (direction == "BUY") {

      return (exitPrice - entryPrice) * lotSize * 100;

    } else {

      return (entryPrice - exitPrice) * lotSize * 100;

    }

  }

  void displayTrade() {

    print("Instrument: $instrument");
    print("Direction: $direction");
    print("Entry Price: $entryPrice");
    print("Exit Price: $exitPrice");
    print("Lot Size: $lotSize");
    print("Profit/Loss: ${calculateProfit()}");
    print("------------------------");

  }

}

void main() {

  List<Trade> trades = [

    Trade(
        instrument: "XAUUSD",
        direction: "BUY",
        entryPrice: 2650,
        exitPrice: 2660,
        lotSize: 0.10
    ),

    Trade(
        instrument: "XAUUSD",
        direction: "SELL",
        entryPrice: 2660,
        exitPrice: 2665,
        lotSize: 0.10
    )

  ];

  double netProfit = 0;

  for (Trade trade in trades) {

    trade.displayTrade();

    netProfit += trade.calculateProfit();

  }

  print("Total Net Profit: $netProfit");

}
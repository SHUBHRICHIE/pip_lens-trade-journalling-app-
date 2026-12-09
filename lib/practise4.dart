void main() {
  List<String> trades = ["XAUUSD", "GBPUSD", "JPYUSD", "EURUSD"];
  trades.add('INDUSD');
  trades.remove("JPYUSD");
  trades.removeAt(1);
  print(trades.contains('INDUSD'));
  print(trades.length);
  trades.sort();
  print(trades);
  print(trades[0]);
  print(trades[1]);

  for (int i = 0; i < trades.length; i++) {
    print(trades[i]);
  }
  print("--------------------");

  // maps
  Map<String, dynamic> trade = {
    "instrument": "XAUUSD",
    "ENTRY": 2309,
    "EXIT": 3444,
    "LOT": 5,
    "PROFITS": 5000
  };
  print(trade);
  print(trade["instrument"]);
  print(trade["ENTRY"]);
  print("--------------------");

  // wap a program to create a list of multiple trade entries
  List<Map<String, dynamic>> tradess = [
    {
      "INSTRUMENT": "XAUUSD",
      "DIRECTION": "BUY",
      "PROFIT": 400,
      "LOSS": 500
    },
    {
      "INSTRUMENT": "JPYUSD",
      "DIRECTION": "BUY",
      "PROFIT": 400,
      "LOSS": 500
    },
    {
      "INSTRUMENT": "INRUSD",
      "DIRECTION": "BUY",
      "PROFIT": 400,
      "LOSS": 500
    },
    {
      "INSTRUMENT": "EURUSD",
      "DIRECTION": "SELL",
      "PROFIT": 0,
      "LOSS": -400
    }
  ];

  print(tradess);
}

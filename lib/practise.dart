void main(){
    String tradername="Shubham";
    String instrument="XAUUSD";
    int noOfTrades=20;
    double accountBalance=100000;
    bool isProfitable=true;
    int winning=20;
    int loosing=10;
    double profit=0;
    double loss=0;

    //arithmatic operations
    double newBalance= accountBalance+profit-loss;

    // condiation relational and logical operations

    if(profit>0){
        print("won streak");
    }
    else if(profit==0){
        print("breakeven");
    }
    else if(profit>=500 && loss<=1000){
        print("funded account yet to get cleared");
    }
    else if(profit==1000 || loss==0 ){
        print("account cleared");
    }
    else{
        print("loose streak");
    }



    print("tradername: $tradername");
    print(instrument);
    print(noOfTrades);
    print(accountBalance);
    print(tradername);
    print(isProfitable);
    print("winning:$winning");
    print("loosing:$loosing");
    print("$profit");
    print("$loss");
    print("new balance $newBalance");
}
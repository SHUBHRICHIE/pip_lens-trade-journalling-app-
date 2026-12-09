//wap to create a winrate calculator

double winrate(double wins,double trades){

    double winrate=wins/trades*100;

    return winrate;
}
void main(){

    double result=winrate(2,4);
    print("the result is,$result%");
}
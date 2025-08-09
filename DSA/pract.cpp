#include<iostream>
using namespace std;
int main(){
    int n = 10829;
    int sum = 0;
    while(n>0){
        if((n%10)%2 != 0){
            sum += n%10;
        }
        n = n / 10;
    }
    cout<<sum<<endl;
    return 0;
}
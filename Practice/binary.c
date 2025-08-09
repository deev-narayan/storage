#include<stdio.h>
#include<stdbool.h>

void bubbleSort(int arr[], int n) {
    for (int i = 0; i < n - 1; i++) {
        for (int j = 0; j < n - i - 1; j++) {
            if (arr[j] > arr[j + 1]) {
                // swap arr[j] and arr[j+1]
                int temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
            }
        }
    }
}

int main(){
    int arr[10] = {10,1,27,42,36,9,2,34,21,11};
    int l = 0;
    int h = sizeof(arr)/sizeof(arr[0])-1;
    bubbleSort(arr,(h+1));
    for(int i =0; i<=h;i++){
        printf("%d \n",arr[i]);
    }
    int key;
    bool isKeyFound = false;
    printf("Enter the key Element which you want to find :");
    scanf("%d",&key);
    int i =0;
    while(l<=h){
        int mid = (l+h)/2;
        if(key == arr[mid]){
            isKeyFound = true;
            printf("Key found \n");
            break;
        }
        else if(key<arr[mid]){
            h = mid-1;
        }
        else{
            l = mid+1;
        }
        i++;
    }
    if(isKeyFound == false){
        printf("Key is not found in the array element \n");
    }
    printf("Time complexity is : O( %d ) \n",i);
    return 0;
}


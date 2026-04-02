#include <thread>
#include <atomic>
#include <vector>
#include <iostream>
#include <windows.h>

#include "my_queue.h"

my_queue<long long> q;

std::atomic<long long> ans(0);
std::atomic<long long> ans_check(0);
bool finish = false;

void in(){
    for (int i=0; i<100000; i++){
        q.push(i);
    }
}

void add(){
    while (finish == false){
        auto res = q.get();
        if (res.second == true){
            ans += res.first;
        }
    }
}

int main(){
    std::vector<std::thread> v;
    std::thread end(add);
    constexpr int num_of_thread=1;
    for (int i=0; i<num_of_thread; i++){
        v.push_back(std::thread(in));
    }
    for (int i=0; i<num_of_thread; i++){
        v[i].join();
    }
    Sleep(1000);
    finish = true;
    end.join();
    std::cout << ans << std::endl;
    for (int i=0; i<100000; i++){
        ans_check += i;
    }
    ans_check = ans_check * (long long)num_of_thread;
    std::cout << ans_check << std::endl;
    return 0;
}

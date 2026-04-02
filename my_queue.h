#include <thread>
#include <mutex>
#include <queue>
#include <atomic>


template <typename DataType>
class my_queue{
    constexpr static size_t ARR_SIZE = 1<<12;
    using sub_queue = std::queue<DataType>;

private:
    std::atomic<int> head, tail;
    std::array<sub_queue, ARR_SIZE> arr;
public:
    my_queue(/* args */){
        // do nothing
    }
    ~my_queue(){
        // do nothing
    }
    void push(DataType x){
        int cur=head++;
        arr[cur%ARR_SIZE].push(x);
    }

    std::pair<DataType, bool> get(){
        if (tail>=head){
            return std::make_pair(DataType(), false);
        }
        int cur=tail++;
        DataType val = arr[cur%ARR_SIZE].front();
        arr[cur%ARR_SIZE].pop();
        return std::make_pair(val, true);
    }
};








//multigen.cpp 生成10组100以内的数字对
#include "testlib.h"
#include <iostream>
 
using namespace std;
 
void writeTest(int test)
{
    // startTest(test);
    cout<<20<<endl<<20<<' '<<20<<endl;
    int length = rnd.wnext(1, 1000, opt<int>(1));
    // cout << rnd.next("[a-zA-Z0-9]{1,%d}", 2) << endl;
    // cout << rnd.next("[a-zA-Z0-9]{1,%d}", length) << endl;
}
 
int main(int argc, char* argv[])
{
    registerGen(argc, argv, 1);
 
    // for (int i = 1; i <= 10; i++)
        writeTest(1);
    
    return 0;
}
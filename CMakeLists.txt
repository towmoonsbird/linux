cmake_minimum_required(VERSION 4.3)
project(Linux C)

set(CMAKE_C_STANDARD 11)

add_executable(Linux1 main.c
        )
add_executable(Linux2
        mycat.c)
install(TARGETS Linux1 Linux2
        RUNTIME DESTINATION bin)

enable_testing()
#代码里出现循环testing可能会一直run
#add_test(NAME Linux1_runs COMMAND Linux1)

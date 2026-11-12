cmake_minimum_required(VERSION 4.3)
project(Linux C)

set(CMAKE_C_STANDARD 11)

add_executable(Linux1 main.c
        )
add_executable(Linux2
        mycat.c)
cmake_minimum_required(VERSION 3.10)
project(SimpleCalc LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_library(calc STATIC calculator.cpp)

add_executable(app main.cpp)

target_link_libraries(app PRIVATE calc)

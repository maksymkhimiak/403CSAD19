cmake_minimum_required(VERSION 3.20)

project(hello LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

if(MSVC)
    set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
endif()

include(FetchContent)

FetchContent_Declare(
    googletest
    URL https://github.com/google/googletest/archive/refs/tags/v1.14.0.zip
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
)
FetchContent_MakeAvailable(googletest)

add_library(calc src/calc.cpp)
target_include_directories(calc PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/src")

add_executable(hello src/main.cpp)
target_link_libraries(hello PRIVATE calc)

enable_testing()

add_executable(calc_tests tests/test_calc.cpp)
target_link_libraries(calc_tests PRIVATE calc GTest::gtest_main)

include(GoogleTest)
gtest_discover_tests(calc_tests)

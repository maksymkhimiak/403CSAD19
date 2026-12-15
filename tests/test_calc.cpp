#include "calc.hpp"

#include <gtest/gtest.h>

TEST(Calc, BasicAddition) {
    EXPECT_EQ(ki403::add(2, 3), 5);
}

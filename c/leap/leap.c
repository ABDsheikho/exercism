#include "leap.h"
#include <stdbool.h>

bool leap_year(int year) {
  // for every 400 year...
  // the following condition will be positive & return 300 time
  if (year % 4 != 0) {
    return false;
  }
  // the following condition will be negative and skipped 96 time
  if (year % 100 == 0) {
    // the following condition will return the result of the other 4 years
    return year % 400 == 0;
  }
  return true;
}

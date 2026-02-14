#include "collatz_conjecture.h"

int steps(int start) {
  if (start < 1) {
    return ERROR_VALUE;
  }
  int step = 0;
  while (start > 1) {
    step++;
    if ((start & 1) == 0) {
      start = start >> 1;
    } else {
      start = (start * 3) + 1;
    }
  }
  return step;
}

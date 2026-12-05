/* Include files */

#include "Caravateanu_LAB8_task2_cgxe.h"
#include "m_umDujtUCId2BRhH0lXm9OG.h"

unsigned int cgxe_Caravateanu_LAB8_task2_method_dispatcher(SimStruct* S, int_T
  method, void* data)
{
  if (ssGetChecksum0(S) == 242545456 &&
      ssGetChecksum1(S) == 3019338761 &&
      ssGetChecksum2(S) == 1664280821 &&
      ssGetChecksum3(S) == 1273560843) {
    method_dispatcher_umDujtUCId2BRhH0lXm9OG(S, method, data);
    return 1;
  }

  return 0;
}

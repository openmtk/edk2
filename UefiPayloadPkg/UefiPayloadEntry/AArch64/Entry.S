// SPDX-License-Identifier: BSD-2-Clause-Patent
#include <AsmMacroLib.h>

// The direct coreboot boot protocol supplies a table pointer in x0.
// A zero base preserves the caller-provided stack and return address.
ASM_FUNC(_ModuleEntryPoint)
  ldr   x1, =FixedPcdGet64 (PcdPayloadWorkspaceBase)
  cbnz  x1, 1f
  b     PayloadEntryPoint
1:
  msr   daifset, #0xf
  msr   tpidr_el0, xzr
  mov   x19, x0
  ldr   x2, =FixedPcdGet32 (PcdSystemMemoryUefiRegionSize)
  add   x1, x1, x2
  mov   sp, x1
  bl    ArmEnableVFP
  mov   x0, x19
  bl    PayloadEntryPoint
2:
  wfe
  b     2b

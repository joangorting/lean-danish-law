import StkRewrite.Core

open StkRewrite

-- TAMPER: zero subsection target (`Stk. 1-2 bliver herefter stk. 0-1.`)
def badZeroShift : RewriteOp := .stkShiftRange 32 1 2 0 1

-- MUST FAIL: opWellFormed enforces positive subsection numbers (1 <= oldStart and 1 <= newStart)
theorem tamper_zero_subsection_shift :
    opWellFormed badZeroShift = true := by
  decide

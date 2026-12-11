import StkRewrite.Core

open StkRewrite

-- TAMPER: mismatched range span length (oldEnd - oldStart = 2 != newEnd - newStart = 95)
def badOp : RewriteOp := .stkShiftRange 2976 3 5 4 99

-- MUST FAIL: opWellFormed enforces oldStart <= oldEnd /\ newStart <= newEnd /\ oldEnd - oldStart = newEnd - newStart
theorem tamper_malformed_range_shift :
    opWellFormed badOp = true := by
  decide

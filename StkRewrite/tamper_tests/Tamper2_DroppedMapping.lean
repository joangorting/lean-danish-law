import StkRewrite.Bills.L00106_Sec4

open StkRewrite

-- TAMPER: drop stk. 7 -> stk. 3 from § 12 (paraId 384) by only shifting stk. 6 -> stk. 2
def base12 : List Addr := [(384, 1), (384, 2), (384, 3), (384, 4), (384, 5), (384, 6), (384, 7)]

def droppedOps : List RewriteOp :=
  [ .stkRepeal 384 [2, 3, 4, 5],
    .stkShiftSingle 384 6 2 ]  -- DROPPED stk. 7 -> stk. 3!

def droppedState : AddressState :=
  applyOps base12 droppedOps

-- MUST FAIL: expected surviving image for § 12 is [(384,1), (384,2), (384,3)], not [(384,1), (384,2), (384,7)]
theorem tamper_dropped_mapping :
    hasExpectedImage droppedState [(384, 1), (384, 2), (384, 3)] = true := by
  decide

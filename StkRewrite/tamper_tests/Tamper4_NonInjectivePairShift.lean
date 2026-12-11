import StkRewrite.Core

open StkRewrite

-- TAMPER: non-injective shift mapping both stk. 6 and stk. 7 to stk. 2
def base12 : List Addr := [(384, 1), (384, 2), (384, 3), (384, 4), (384, 5), (384, 6), (384, 7)]

def nonInjState : AddressState :=
  applyOps base12
    [ .stkRepeal 384 [2, 3, 4, 5],
      .stkShiftPair 384 6 7 2 2 ]

-- MUST FAIL: two distinct surviving addresses map to (384, 2)
theorem tamper_non_injective :
    survivingInjective nonInjState = true := by
  decide

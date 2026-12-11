import StkRewrite.Bills.L00089_Sec7

open StkRewrite

-- TAMPER: claim wrong delta (+2 instead of +1) on L 89 § 7 nr. 6 (§ 93, stk. 3 -> stk. 5)
def wrongOps : List RewriteOp :=
  [ .stkShiftRange 2976 3 5 5 7,
    .stkInsert 2976 [3] ]

def wrongState : AddressState :=
  applyOps StkRewrite.Bills.L00089_Sec7.baseAddrs wrongOps

-- MUST FAIL: surviving image does not match the true expected image of L 89 § 7
theorem tamper_wrong_delta :
    hasExpectedImage wrongState StkRewrite.Bills.L00089_Sec7.expectedSurvivingImage = true := by
  decide

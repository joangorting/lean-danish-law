import StkRewrite.Bills.L00106_Sec3

open StkRewrite

-- TAMPER: apply nr. 7 (repeal current stk. 12) BEFORE nr. 6 (repeal 5,6 and shift 7-14 -> 5-12)
-- § 193 = 193 * 32 = 6176
def base193 : List Addr :=
  [(6176, 1), (6176, 2), (6176, 3), (6176, 4), (6176, 5), (6176, 6), (6176, 7),
   (6176, 8), (6176, 9), (6176, 10), (6176, 11), (6176, 12), (6176, 13), (6176, 14)]

def wrongOrderState : AddressState :=
  applyOps base193
    [ .stkRepeal 6176 [12],
      .stkRepeal 6176 [5, 6],
      .stkShiftRange 6176 7 14 5 12 ]

-- MUST FAIL: pre-bill stk. 14 was NOT repealed (it shifted to stk. 12), while pre-bill stk. 12 was wrongly repealed!
theorem tamper_wrong_composition_order :
    wrongOrderState.mapPre (6176, 14) = .repealed := by
  decide

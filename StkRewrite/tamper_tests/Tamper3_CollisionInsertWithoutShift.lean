import StkRewrite.Core

open StkRewrite

-- TAMPER: insert stk. 3 into § 93 (paraId 2976) WITHOUT shifting existing stk. 3-5
def base93 : List Addr := [(2976, 1), (2976, 2), (2976, 3), (2976, 4), (2976, 5)]

def collidingState : AddressState :=
  applyOps base93 [ .stkInsert 2976 [3] ]

-- MUST FAIL: inserted (2976, 3) collides with surviving (2976, 3)
theorem tamper_collision_disjoint :
    insertedDisjoint collidingState = true := by
  decide

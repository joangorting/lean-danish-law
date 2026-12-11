import StkRewrite.Core

open StkRewrite

-- TAMPER: model L 106 § 4 nr. 61 as pure paraRepeal (the exact Phase A Track 2 bug!)
-- § 15 a = 15*32 + 1 = 481, § 15 b = 15*32 + 2 = 482
def base15 : List Addr := [(481, 1), (481, 2), (482, 1)]

def misclassifiedState : AddressState :=
  applyOps base15 [ .paraRepeal [481, 482] ]

-- MUST FAIL: under pure paraRepeal, § 15 b (482, 1) does NOT exist in post-bill state!
theorem tamper_misclassified_repeal_and_insert :
    postExists misclassifiedState (482, 1) = true := by
  decide

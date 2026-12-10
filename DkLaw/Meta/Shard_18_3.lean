import DkLaw.Basic
import DkLaw.Index.B_18

namespace DkLaw.Meta.Shard_18_3
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20260973805:concerns_1", "B20250157105"⟩]
def expectedOutside : List (String × String) := []
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 18) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_18.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_18_3

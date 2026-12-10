import DkLaw.Basic
import DkLaw.Index.B_23

namespace DkLaw.Meta.Shard_23_3
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20260097705:concerns_3", "A20260066929"⟩, ⟨"B20260100705:concerns_1", "A20250077430"⟩, ⟨"B20260103105:concerns_4", "A20260044529"⟩, ⟨"B20260115005:concerns_4", "A20250077430"⟩, ⟨"B20260117205:concerns_1", "A20250077430"⟩, ⟨"B20260118705:concerns_1", "A20240124429"⟩]
def expectedOutside : List (String × String) := []
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 23) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_23.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_23_3

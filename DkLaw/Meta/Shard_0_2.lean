import DkLaw.Basic
import DkLaw.Index.B_0

namespace DkLaw.Meta.Shard_0_2
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20260112305:concerns_1", "A20240043529"⟩, ⟨"B20260112405:concerns_1", "A20240043529"⟩, ⟨"B20260118005:concerns_1", "A20260042029"⟩, ⟨"B20260118105:concerns_2", "A20240043529"⟩, ⟨"B20260118205:concerns_5", "A20240043529"⟩, ⟨"B20260121605:concerns_1", "A20260064429"⟩]
def expectedOutside : List (String × String) := []
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 0) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_0.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_0_2

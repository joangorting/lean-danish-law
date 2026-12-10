import DkLaw.Basic
import DkLaw.Index.B_4

namespace DkLaw.Meta.Shard_4_2
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20260104905:concerns_1", "A20210028530"⟩, ⟨"B20260115005:concerns_2", "A20240032729"⟩, ⟨"B20260116005:concerns_1", "A20180002729"⟩, ⟨"B20260121805:concerns_2", "A20250063229"⟩]
def expectedOutside : List (String × String) := []
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 4) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_4.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_4_2

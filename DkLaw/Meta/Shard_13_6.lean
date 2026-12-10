import DkLaw.Basic
import DkLaw.Index.B_13

namespace DkLaw.Meta.Shard_13_6
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20260104205:concerns_1", "A20240103129"⟩, ⟨"B20260104305:concerns_1", "A20240103129"⟩, ⟨"B20260104405:concerns_1", "A20240103129"⟩, ⟨"B20260113805:concerns_1", "A20250020629"⟩, ⟨"B20260114305:concerns_1", "A20260090229"⟩, ⟨"B20260115205:concerns_1", "A20240108829"⟩]
def expectedOutside : List (String × String) := []
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 13) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_13.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_13_6

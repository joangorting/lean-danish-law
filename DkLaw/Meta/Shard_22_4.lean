import DkLaw.Basic
import DkLaw.Index.B_22

namespace DkLaw.Meta.Shard_22_4
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20260087305:concerns_2", "A20240039629"⟩, ⟨"B20260087405:concerns_2", "A20240039629"⟩, ⟨"B20260087605:concerns_1", "A20250101729"⟩, ⟨"B20260088105:concerns_1", "A20260038129"⟩, ⟨"B20260090105:concerns_1", "A20220087130"⟩, ⟨"B20260093405:concerns_1", "A20240006029"⟩, ⟨"B20260093705:concerns_2", "A20250101729"⟩, ⟨"B20260095105:concerns_1", "A20170096929"⟩, ⟨"B20260098605:concerns_1", "A20240039629"⟩, ⟨"B20260101505:concerns_1", "A20250113429"⟩, ⟨"B20260104505:concerns_1", "A20260038129"⟩, ⟨"B20260109105:concerns_1", "A20250101729"⟩, ⟨"B20260115005:concerns_1", "A20230054229"⟩, ⟨"B20260122205:concerns_1", "A20260038129"⟩]
def expectedOutside : List (String × String) := []
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 22) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_22.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_22_4

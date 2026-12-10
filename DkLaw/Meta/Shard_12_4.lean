import DkLaw.Basic
import DkLaw.Index.B_12

namespace DkLaw.Meta.Shard_12_4
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20260085105:concerns_2", "A20250120029"⟩, ⟨"B20260085505:concerns_1", "A20180128229"⟩, ⟨"B20260098605:concerns_2", "A20240069129"⟩, ⟨"B20260100205:concerns_1", "A20260044229"⟩, ⟨"B20260100305:concerns_1", "A20260044229"⟩, ⟨"B20260101705:concerns_1", "A20260044229"⟩, ⟨"B20260101805:concerns_1", "A20230038629"⟩, ⟨"B20260112005:concerns_1", "A20250120029"⟩, ⟨"B20260112205:concerns_1", "A20250120029"⟩, ⟨"B20260112905:concerns_1", "A20260044229"⟩, ⟨"B20260116905:concerns_1", "A20240069129"⟩, ⟨"B20260118205:concerns_3", "A20240011629"⟩, ⟨"B20260118505:concerns_1", "A20260044229"⟩]
def expectedOutside : List (String × String) := []
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 12) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_12.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_12_4

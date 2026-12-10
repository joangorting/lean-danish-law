import DkLaw.Basic
import DkLaw.Index.B_3

namespace DkLaw.Meta.Shard_3_4
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20260056105:concerns_5", "A20260097529"⟩, ⟨"B20260056705:concerns_2", "A20160171530"⟩, ⟨"B20260062505:concerns_1", "A20240114929"⟩, ⟨"B20260063705:change_1", "B20260096305"⟩, ⟨"B20260067905:concerns_3", "A20260046729"⟩, ⟨"B20260090705:concerns_1", "A20220022129"⟩, ⟨"B20260091005:change_1", "B20260101005"⟩, ⟨"B20260093205:concerns_1", "A20190076629"⟩, ⟨"B20260095405:concerns_1", "A20250000230"⟩, ⟨"B20260097305:concerns_1", "A20250000230"⟩, ⟨"B20260103105:concerns_5", "A20260046729"⟩, ⟨"B20260103205:concerns_3", "A20260097529"⟩, ⟨"B20260107705:concerns_1", "A20260097529"⟩, ⟨"B20260118205:concerns_4", "A20240015129"⟩]
def expectedOutside : List (String × String) := [("B20260063705:change_1", "B20260096305"), ("B20260091005:change_1", "B20260101005"), ("B20260095405:concerns_1", "A20250000230"), ("B20260097305:concerns_1", "A20250000230")]
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 3) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_3.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_3_4

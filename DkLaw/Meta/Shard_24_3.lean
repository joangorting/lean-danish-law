import DkLaw.Basic
import DkLaw.Index.B_24

namespace DkLaw.Meta.Shard_24_3
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20260071805:concerns_1", "A20260011829"⟩, ⟨"B20260073105:concerns_1", "A20260011829"⟩, ⟨"B20260096005:concerns_3", "A20230069229"⟩, ⟨"B20260099305:concerns_5", "A20250033129"⟩, ⟨"B20260100705:concerns_2", "A20260011829"⟩, ⟨"B20260102605:concerns_1", "A20260011829"⟩, ⟨"B20260105505:concerns_2", "A20260011829"⟩, ⟨"B20260112305:concerns_3", "A20260011829"⟩, ⟨"B20260113705:concerns_1", "A20260011829"⟩, ⟨"B20260115005:concerns_5", "A20260011829"⟩, ⟨"B20260116705:concerns_1", "A20260011829"⟩, ⟨"B20260116805:concerns_1", "A20260011829"⟩, ⟨"B20260118105:concerns_5", "A20260011829"⟩, ⟨"B20260118205:concerns_9", "A20260011829"⟩, ⟨"B20260120805:concerns_1", "A20260046429"⟩]
def expectedOutside : List (String × String) := []
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 24) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_24.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_24_3

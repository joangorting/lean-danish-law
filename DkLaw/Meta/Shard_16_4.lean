import DkLaw.Basic
import DkLaw.Index.B_16

namespace DkLaw.Meta.Shard_16_4
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20260085105:concerns_3", "A20260084229"⟩, ⟨"B20260085205:concerns_2", "A20260084229"⟩, ⟨"B20260085305:concerns_1", "A20260084229"⟩, ⟨"B20260085405:concerns_1", "A20260084229"⟩, ⟨"B20260095005:concerns_1", "A20260084229"⟩, ⟨"B20260095505:concerns_1", "A20250053729"⟩, ⟨"B20260096605:concerns_1", "A20260084229"⟩, ⟨"B20260100605:concerns_1", "A20260084229"⟩, ⟨"B20260101405:concerns_1", "A20250109929"⟩, ⟨"B20260101605:concerns_1", "A20250099529"⟩, ⟨"B20260102105:concerns_2", "A20250099529"⟩, ⟨"B20260103205:concerns_2", "A20260068029"⟩, ⟨"B20260105805:concerns_1", "A20260068029"⟩, ⟨"B20260106105:concerns_1", "A20260084229"⟩, ⟨"B20260107705:concerns_2", "A20260107230"⟩, ⟨"B20260116505:concerns_1", "A20220120329"⟩, ⟨"B20260118205:concerns_7", "A20250053729"⟩, ⟨"B20260118605:concerns_1", "A20240090729"⟩]
def expectedOutside : List (String × String) := []
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 16) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_16.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_16_4
